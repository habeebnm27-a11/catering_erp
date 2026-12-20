-- Migration: 001_initial_schema
-- Description: Core tenant-aware schema for Catering ERP
-- Locale: INR, Asia/Kolkata, April-March FY

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- ============================================================
-- TABLES
-- ============================================================

-- Organizations (tenant root)
CREATE TABLE organizations (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name TEXT NOT NULL,
  slug TEXT UNIQUE NOT NULL,
  currency TEXT NOT NULL DEFAULT 'INR',
  timezone TEXT NOT NULL DEFAULT 'Asia/Kolkata',
  financial_year_start_month INTEGER NOT NULL DEFAULT 4,
  settings JSONB DEFAULT '{}',
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- Branches
CREATE TABLE branches (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE CASCADE,
  name TEXT NOT NULL,
  code TEXT NOT NULL,
  address TEXT,
  city TEXT,
  state TEXT,
  pincode TEXT,
  is_active BOOLEAN NOT NULL DEFAULT true,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  UNIQUE(organization_id, code)
);

-- Profiles (extends auth.users)
CREATE TABLE profiles (
  id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  full_name TEXT,
  phone TEXT,
  avatar_url TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- Roles
CREATE TABLE roles (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE CASCADE,
  name TEXT NOT NULL,
  description TEXT,
  permissions JSONB DEFAULT '[]',
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  UNIQUE(organization_id, name)
);

-- Memberships (user-organization)
CREATE TABLE memberships (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  organization_id UUID NOT NULL REFERENCES organizations(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
  role_id UUID NOT NULL REFERENCES roles(id) ON DELETE RESTRICT,
  is_active BOOLEAN NOT NULL DEFAULT true,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  UNIQUE(organization_id, user_id)
);

-- Branch memberships (user-branch specific)
CREATE TABLE branch_memberships (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  branch_id UUID NOT NULL REFERENCES branches(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
  membership_id UUID NOT NULL REFERENCES memberships(id) ON DELETE CASCADE,
  role_id UUID NOT NULL REFERENCES roles(id) ON DELETE RESTRICT,
  is_active BOOLEAN NOT NULL DEFAULT true,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  UNIQUE(branch_id, user_id)
);

-- Audit logs
CREATE TABLE audit_logs (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  organization_id UUID REFERENCES organizations(id) ON DELETE SET NULL,
  user_id UUID REFERENCES profiles(id) ON DELETE SET NULL,
  branch_id UUID REFERENCES branches(id) ON DELETE SET NULL,
  action TEXT NOT NULL,
  entity_type TEXT NOT NULL,
  entity_id UUID,
  old_data JSONB,
  new_data JSONB,
  ip_address INET,
  user_agent TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- ============================================================
-- INDEXES
-- ============================================================

CREATE INDEX idx_branches_org ON branches(organization_id);
CREATE INDEX idx_branches_active ON branches(organization_id, is_active);
CREATE INDEX idx_memberships_org ON memberships(organization_id);
CREATE INDEX idx_memberships_user ON memberships(user_id);
CREATE INDEX idx_roles_org ON roles(organization_id);
CREATE INDEX idx_branch_memberships_branch ON branch_memberships(branch_id);
CREATE INDEX idx_branch_memberships_user ON branch_memberships(user_id);
CREATE INDEX idx_branch_memberships_membership ON branch_memberships(membership_id);
CREATE INDEX idx_audit_logs_org ON audit_logs(organization_id);
CREATE INDEX idx_audit_logs_user ON audit_logs(user_id);
CREATE INDEX idx_audit_logs_branch ON audit_logs(branch_id);
CREATE INDEX idx_audit_logs_created ON audit_logs(organization_id, created_at DESC);
CREATE INDEX idx_audit_logs_entity ON audit_logs(entity_type, entity_id);

-- ============================================================
-- UPDATED_AT TRIGGERS
-- ============================================================

CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = now();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER set_updated_at BEFORE UPDATE ON organizations
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER set_updated_at BEFORE UPDATE ON branches
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER set_updated_at BEFORE UPDATE ON profiles
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER set_updated_at BEFORE UPDATE ON roles
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER set_updated_at BEFORE UPDATE ON memberships
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER set_updated_at BEFORE UPDATE ON branch_memberships
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- ============================================================
-- ROW LEVEL SECURITY
-- ============================================================

ALTER TABLE organizations ENABLE ROW LEVEL SECURITY;
ALTER TABLE branches ENABLE ROW LEVEL SECURITY;
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE roles ENABLE ROW LEVEL SECURITY;
ALTER TABLE memberships ENABLE ROW LEVEL SECURITY;
ALTER TABLE branch_memberships ENABLE ROW LEVEL SECURITY;
ALTER TABLE audit_logs ENABLE ROW LEVEL SECURITY;

-- Helper function: get user's organization_id
CREATE OR REPLACE FUNCTION auth_org_id()
RETURNS UUID AS $$
  SELECT organization_id FROM memberships
  WHERE user_id = auth.uid() AND is_active = true
  LIMIT 1;
$$ LANGUAGE sql STABLE SECURITY DEFINER;

-- Helper function: check if user has role in org
CREATE OR REPLACE FUNCTION has_org_role(required_role TEXT)
RETURNS BOOLEAN AS $$
  SELECT EXISTS(
    SELECT 1 FROM memberships m
    JOIN roles r ON r.id = m.role_id
    WHERE m.user_id = auth.uid()
    AND m.organization_id = auth_org_id()
    AND m.is_active = true
    AND r.name = required_role
  );
$$ LANGUAGE sql STABLE SECURITY DEFINER;

-- Organizations: users can read their own org
CREATE POLICY org_select ON organizations
  FOR SELECT USING (id = auth_org_id());
CREATE POLICY org_update ON organizations
  FOR UPDATE USING (id = auth_org_id() AND has_org_role('owner'));

-- Branches: users can see branches in their org
CREATE POLICY branches_select ON branches
  FOR SELECT USING (organization_id = auth_org_id());
CREATE POLICY branches_insert ON branches
  FOR INSERT WITH CHECK (organization_id = auth_org_id() AND has_org_role('owner'));
CREATE POLICY branches_update ON branches
  FOR UPDATE USING (organization_id = auth_org_id() AND has_org_role('owner'));
CREATE POLICY branches_delete ON branches
  FOR DELETE USING (organization_id = auth_org_id() AND has_org_role('owner'));

-- Profiles: users can read/update own profile
CREATE POLICY profiles_select ON profiles
  FOR SELECT USING (id = auth.uid() OR id IN (
    SELECT m.user_id FROM memberships m WHERE m.organization_id = auth_org_id() AND m.is_active = true
  ));
CREATE POLICY profiles_update ON profiles
  FOR UPDATE USING (id = auth.uid());
CREATE POLICY profiles_insert ON profiles
  FOR INSERT WITH CHECK (id = auth.uid());

-- Roles: org-scoped
CREATE POLICY roles_select ON roles
  FOR SELECT USING (organization_id = auth_org_id());
CREATE POLICY roles_write ON roles
  FOR ALL USING (organization_id = auth_org_id() AND has_org_role('owner'));

-- Memberships: org-scoped
CREATE POLICY memberships_select ON memberships
  FOR SELECT USING (organization_id = auth_org_id() AND is_active = true);
CREATE POLICY memberships_write ON memberships
  FOR ALL USING (organization_id = auth_org_id() AND has_org_role('owner'));

-- Branch memberships: org-scoped
CREATE POLICY branch_memberships_select ON branch_memberships
  FOR SELECT USING (
    branch_id IN (SELECT id FROM branches WHERE organization_id = auth_org_id())
  );
CREATE POLICY branch_memberships_write ON branch_memberships
  FOR ALL USING (
    branch_id IN (SELECT id FROM branches WHERE organization_id = auth_org_id())
    AND has_org_role('owner')
  );

-- Audit logs: read-only for org members, insert via trigger
CREATE POLICY audit_logs_select ON audit_logs
  FOR SELECT USING (organization_id = auth_org_id());
CREATE POLICY audit_logs_insert ON audit_logs
  FOR INSERT WITH CHECK (organization_id = auth_org_id());
