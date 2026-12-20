# Catering ERP

A production-minded, multi-tenant catering ERP built with Next.js App Router, TypeScript, Tailwind CSS, and Supabase.

## Phase 1: Foundation

This repository establishes the foundational architecture for a tenant-aware, multi-branch catering ERP system.

### Tech Stack

- **Framework**: Next.js 14 (App Router)
- **Language**: TypeScript (strict mode)
- **Styling**: Tailwind CSS 3.4
- **Backend**: Supabase (PostgreSQL + Auth + RLS)

### Key Features

- Multi-tenant architecture with organization isolation
- Multi-branch support with branch-level permissions
- Role-based access control (RBAC)
- Tenant-aware Row Level Security (RLS)
- Audit logging for compliance
- Responsive dashboard shell with demo KPIs
- Supabase browser and server clients
- Indian locale: INR currency, Asia/Kolkata timezone, April–March financial year

### Project Structure

```
catering_erp/
├── src/
│   ├── app/              # Next.js App Router pages
│   ├── components/       # Reusable React components
│   └── lib/
│       └── supabase/     # Supabase client configurations
├── supabase/
│   └── migrations/       # SQL migrations
├── docs/
│   └── PHASE_1.md        # Phase 1 documentation
├── .env.example          # Environment variables template
├── tailwind.config.ts    # Tailwind configuration
├── tsconfig.json         # TypeScript configuration
└── package.json          # Dependencies and scripts
```

### Database Schema

The foundation includes the following core tables with tenant-aware RLS:

- `organizations` - Tenant root
- `branches` - Physical locations under organizations
- `profiles` - User profiles linked to auth.users
- `memberships` - User-organization relationships with roles
- `roles` - Available roles in the system
- `branch_memberships` - User-branch specific permissions
- `audit_logs` - Compliance and audit trail

### Getting Started

1. **Clone the repository**
   ```bash
   git clone https://github.com/habeebnm27-a11/catering_erp.git
   cd catering_erp
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Set up environment variables**
   ```bash
   cp .env.example .env.local
   ```
   
   Edit `.env.local` and add your Supabase credentials:
   - `NEXT_PUBLIC_SUPABASE_URL` - Your Supabase project URL
   - `NEXT_PUBLIC_SUPABASE_ANON_KEY` - Your Supabase anon/public key

4. **Run database migrations**
   ```bash
   supabase db push
   ```

5. **Start the development server**
   ```bash
   npm run dev
   ```

   Open http://localhost:3000 in your browser.

### Available Scripts

- `npm run dev` - Start development server
- `npm run build` - Build for production
- `npm run start` - Start production server
- `npm run lint` - Run ESLint

### Security

- No secrets committed to repository
- Environment variables via `.env.local` (gitignored)
- Row Level Security enforced at database level
- Tenant isolation via organization_id foreign keys
- Role-based permissions with branch-level overrides

### License

Private - All rights reserved
