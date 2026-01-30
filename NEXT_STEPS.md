# Next Steps After Organization Model Migration

## Immediate Actions Required

### 1. Regenerate Prisma Client
The Prisma client needs to be regenerated to reflect the new schema:

```bash
npx prisma generate
```

This will:
- Generate the new `Organization` model
- Update the `UserRole` enum with new values (SUPERADMIN, ORGANIZATION_OWNER, LEARNER)
- Remove the old `Company` model
- Create the `PlatformSettings` model

### 2. Database Migration

**For Development Environment:**
```bash
# Reset the database (WARNING: This will delete all data)
npx prisma migrate reset

# This will:
# - Drop the database
# - Create a new database
# - Run all migrations
# - Run the seed file
```

**For Production/Staging:**
```bash
# Create a new migration
npx prisma migrate dev --name organization_model

# Or deploy existing migrations
npx prisma migrate deploy
```

### 3. Verify Seed Data
After migration, verify the seed data was created:

```bash
npx prisma studio
```

Check for:
- 1 PlatformSettings record
- 1 Superadmin user (admin@sgspro.com)
- 1 Organization (Demo organization)
- 1 Organization Owner (owner@demo.com)
- 3 Learners (learner@demo.com, learner2@demo.com, learner3@demo.com)

## Files That Were Updated

### Core Schema & Auth
- ✅ `prisma/schema.prisma` - Complete restructure
- ✅ `src/lib/auth.ts` - Updated for new roles
- ✅ `prisma/seed.ts` - New seed data

### Dashboard Pages
- ✅ `src/app/dashboard/page.tsx` - Role routing
- ✅ `src/app/dashboard/learner/page.tsx` - Renamed from worker
- ✅ `src/app/dashboard/organization/page.tsx` - Renamed from owner
- ✅ `src/app/dashboard/superadmin/page.tsx` - Renamed from engineer

### Components & Middleware
- ✅ `src/components/dashboard/DashboardNav.tsx` - Navigation for new roles
- ✅ `src/middleware.ts` - Route protection
- ✅ `src/app/login/page.tsx` - Demo credentials updated

### Documentation
- ✅ `MIGRATION_ORGANIZATION_MODEL.md` - Complete migration guide
- ✅ `NEXT_STEPS.md` - This file

## Features to Implement

### For Superadmin Dashboard
- [ ] Organizations list page (`/dashboard/superadmin/organizations`)
- [ ] Add organization page (`/dashboard/superadmin/organizations/new`)
- [ ] Edit organization page (`/dashboard/superadmin/organizations/[id]`)
- [ ] Platform analytics page (`/dashboard/superadmin/analytics`)
- [ ] Platform settings page (`/dashboard/superadmin/settings`)

### For Organization Owner Dashboard
- [ ] Courses management (`/dashboard/organization/courses`)
- [ ] Create course page (`/dashboard/organization/courses/new`)
- [ ] Edit course page (`/dashboard/organization/courses/[id]`)
- [ ] Learners management (`/dashboard/organization/learners`)
- [ ] Add learner page (`/dashboard/organization/learners/new`)
- [ ] Reports page (`/dashboard/organization/reports`)
- [ ] News management (`/dashboard/organization/news`)

### For Learner Dashboard
- [ ] Course detail page (`/dashboard/learner/courses/[id]`)
- [ ] Video player with progress tracking
- [ ] Quiz taking page
- [ ] Certificates page (`/dashboard/learner/certificates`)
- [ ] News feed page (`/dashboard/learner/news`)

## API Routes to Update

All API routes that reference `companyId` need to be updated to `organizationId`:

```bash
# Search for files that might need updating
grep -r "companyId" src/app/api/
```

Common patterns to update:
- Query filters: `where: { companyId: ... }` → `where: { organizationId: ... }`
- Session checks: `session.user.companyId` → `session.user.organizationId`
- Authorization: Ensure superadmin can access all organizations

## Testing Checklist

### Authentication
- [ ] Superadmin can login (admin@sgspro.com / admin123)
- [ ] Organization owner can login (owner@demo.com / password123)
- [ ] Learner can login (learner@demo.com / password123)
- [ ] Each role redirects to correct dashboard
- [ ] Role-based route protection works

### Superadmin Features
- [ ] Can view all organizations
- [ ] Can view platform statistics
- [ ] Cannot access organization-specific features without context

### Organization Owner Features
- [ ] Can only see their organization's data
- [ ] Can manage courses
- [ ] Can manage learners
- [ ] Cannot see other organizations' data

### Learner Features
- [ ] Can only see courses from their organization
- [ ] Can track their own progress
- [ ] Cannot access management features

## Known Issues to Address

1. **Old Role References**: Some text content still mentions "worker" or "engineer" - these should be updated to "learner" and "organization owner"

2. **Missing Pages**: Many dashboard sub-pages don't exist yet and need to be created

3. **API Routes**: Existing API routes may still reference the old structure

4. **Storage Config**: Platform settings include storage configuration but actual implementation needs to be completed

## Migration Rollback

If you need to rollback this migration:

1. Restore your database backup
2. Checkout the previous commit
3. Regenerate Prisma client: `npx prisma generate`

## Questions?

If you encounter issues, check:
1. Prisma client was regenerated
2. Database was migrated/reset
3. Seed data was applied
4. Environment variables are correct

## Success Indicators

✅ You'll know the migration is successful when:
- No TypeScript errors in auth.ts related to UserRole
- Database contains PlatformSettings and Organization tables
- Seed data creates all expected records
- All three roles can login and see appropriate dashboards
- Middleware correctly protects role-specific routes
