# Organization Model Migration

## Overview
This document describes the major architectural changes made to the SGS platform to properly implement the organization-based multi-tenancy model with the correct role hierarchy.

## Changes Summary

### 1. Database Schema Changes (`prisma/schema.prisma`)

#### Removed
- **Company** model (incorrectly represented the platform itself)

#### Added
- **PlatformSettings** model - Single record containing SGS platform information (company name, contact details, storage config)
- **Organization** model - Represents client companies that use the platform

#### Updated
- **UserRole** enum:
  - ~~`OWNER`~~ → `SUPERADMIN` (platform administrator)
  - ~~`SAFETY_ENGINEER`~~ → `ORGANIZATION_OWNER` (client who manages their organization)
  - ~~`WORKER`~~ → `LEARNER` (end user who takes courses)

- **User** model:
  - `companyId` → `organizationId` (nullable for SUPERADMIN)
  - SUPERADMIN users don't belong to any organization

- **Course** model:
  - `companyId` → `organizationId`

- **News** model:
  - `companyId` → `organizationId`

- **Department** model:
  - `companyId` → `organizationId`

### 2. Authentication Changes (`src/lib/auth.ts`)

- Updated session interface to use `organizationId` instead of `companyId`
- Made `organizationId` optional (for SUPERADMIN)
- Updated authorization logic to handle SUPERADMIN without organization check
- Regular users (ORGANIZATION_OWNER, LEARNER) must belong to an active organization

### 3. Seed Data Changes (`prisma/seed.ts`)

#### New seed structure:
1. **Platform Settings** - SGS company information
2. **Superadmin User** - `admin@sgspro.com` / `admin123`
3. **Demo Organization** - Sample client company
4. **Organization Owner** - `owner@demo.com` / `password123`
5. **Learners** (3 users) - `learner@demo.com`, `learner2@demo.com`, `learner3@demo.com` / `password123`

### 4. Dashboard Updates

#### Renamed Routes
- `/dashboard/engineer` → `/dashboard/superadmin`
- `/dashboard/owner` → `/dashboard/organization`
- `/dashboard/worker` → `/dashboard/learner`

#### Updated Pages
- **Superadmin Dashboard** - Manages entire platform, views all organizations
- **Organization Dashboard** - Manages courses, learners, and content for their organization
- **Learner Dashboard** - Views and completes assigned courses

### 5. Navigation Component (`src/components/dashboard/DashboardNav.tsx`)

Updated navigation items for each role:
- **SUPERADMIN**: Platform, Organizations, Analytics, Settings
- **ORGANIZATION_OWNER**: Overview, Courses, Learners, Reports, News
- **LEARNER**: My Courses, Certificates, News

### 6. Middleware (`src/middleware.ts`)

Updated route protection:
- `/dashboard/superadmin/*` - SUPERADMIN only
- `/dashboard/organization/*` - ORGANIZATION_OWNER only
- `/dashboard/learner/*` - LEARNER only

## Architecture Rationale

### Before (Incorrect)
```
Company (SGS itself)
  └── Users (OWNER, SAFETY_ENGINEER, WORKER)
```
This incorrectly treated SGS as just another company in the database.

### After (Correct)
```
Platform (SGS)
  ├── PlatformSettings (SGS info)
  ├── Superadmin (manages platform)
  └── Organizations (client companies)
      ├── Organization Owner (manages organization)
      └── Learners (take courses)
```

This correctly separates:
1. **Platform level** - SGS itself (settings, superadmin)
2. **Organization level** - Client companies (organization owners)
3. **User level** - Learners within organizations

## Migration Steps

To apply these changes to an existing database:

1. **Backup your database**
   ```bash
   # Backup command for your database
   ```

2. **Reset the database** (dev environment only)
   ```bash
   npx prisma migrate reset
   ```

3. **Run migrations** (production)
   ```bash
   npx prisma migrate deploy
   ```

4. **Seed the database**
   ```bash
   npx prisma db seed
   ```

## Default Credentials

After seeding:

| Role | Email | Password | Purpose |
|------|-------|----------|---------|
| SUPERADMIN | admin@sgspro.com | admin123 | Platform management |
| ORGANIZATION_OWNER | owner@demo.com | password123 | Demo organization manager |
| LEARNER | learner@demo.com | password123 | Demo learner 1 |
| LEARNER | learner2@demo.com | password123 | Demo learner 2 |
| LEARNER | learner3@demo.com | password123 | Demo learner 3 |

## Next Steps

1. Create additional pages for:
   - Superadmin organization management
   - Organization owner user management
   - Course creation and management
   
2. Update any API routes to use `organizationId` instead of `companyId`

3. Update any client-side components that reference old roles

4. Add proper authorization checks in API routes

## Breaking Changes

⚠️ **This is a breaking change** - Existing data structure is incompatible with the new schema. Migration requires:
- Data transformation from Company → Organization
- User role updates
- All queries using `companyId` must be updated to `organizationId`
