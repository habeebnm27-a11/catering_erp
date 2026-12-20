# Phase 1: Foundation

## Overview

Phase 1 establishes the production-ready foundation for the Catering ERP system including project scaffolding, database schema with tenant-aware security, Supabase integration, and a responsive dashboard shell.

## Deliverables

### 1. Project Configuration

| File | Purpose |
|------|---------|
| package.json | Dependencies and scripts |
| tsconfig.json | TypeScript strict mode configuration |
| tailwind.config.ts | Tailwind CSS with custom brand colors |
| postcss.config.mjs | PostCSS with Tailwind and Autoprefixer |
| next.config.mjs | Next.js configuration |
| .env.example | Environment variable template |
| .gitignore | Git ignore rules for Next.js |

### 2. Database Schema (Supabase/PostgreSQL)

Migration file: supabase/migrations/001_initial_schema.sql

Tables Created:
- organizations: Tenant root with INR currency, Asia/Kolkata timezone, April-March FY
- branches: Physical locations under organizations
- profiles: User profiles linked to auth.users
- roles: Role definitions with JSONB permissions
- memberships: User-organization relationships
- branch_memberships: User-branch specific permissions
- audit_logs: Compliance and audit trail

Security Features:
- Row Level Security enabled on all tables
- Tenant isolation via organization_id
- Helper functions: auth_org_id() and has_org_role()
- Role-based access control policies

Performance:
- Indexes on all foreign keys and frequently queried columns
- Automatic updated_at triggers on all mutable tables

### 3. Supabase Clients

| File | Purpose |
|------|---------|
| src/lib/supabase/client.ts | Browser client using @supabase/ssr |
| src/lib/supabase/server.ts | Server client with cookie-based auth |

### 4. Dashboard Shell

| File | Purpose |
|------|---------|
| src/app/layout.tsx | Root layout with Inter font |
| src/app/page.tsx | Main page entry |
| src/app/globals.css | Global styles with Tailwind |
| src/components/dashboard-shell.tsx | Responsive dashboard with demo KPIs |

Dashboard KPIs (All Marked DEMO):
- Total Revenue (INR)
- Active Orders
- Branches Count
- Team Members
- Inventory Value (INR)
- Upcoming Events
- Customer Satisfaction

All KPIs display a yellow DEMO badge and include a prominent notice that data is demo-only for Phase 1.

### 5. Indian Locale Configuration

- Currency: INR (Indian Rupee) with symbol
- Timezone: Asia/Kolkata
- Financial Year: April-March (default financial_year_start_month = 4)

## Architecture Decisions

1. Next.js App Router: Server-first with React Server Components
2. Supabase SSR: Cookie-based authentication for server components
3. RLS at Database Level: Security enforced in PostgreSQL, not application code
4. Demo Data Pattern: All metrics explicitly marked with visual indicators
5. Strict TypeScript: Full type safety across the codebase

## Security Checklist

- No secrets in repository
- .env.example with placeholder values only
- .env files gitignored
- RLS enabled on all tables
- Tenant isolation via organization_id
- Role-based access control
- Audit logging for compliance

## What is Next (Phase 2)

- Authentication flows (login, signup, password reset)
- Organization and branch management UI
- User management and role assignment
- Real data integration (replacing demo KPIs)
- Ingredient and recipe management
- Purchase order workflows
- Inventory tracking
- Billing and invoicing

## Verification

To verify the setup:

1. npm install - Install dependencies
2. npm run build - Verify TypeScript compilation
3. npm run lint - Run ESLint checks
4. npm run dev - Start development server
5. Navigate to http://localhost:3000 - View dashboard
