# Development Workflow Guide

## Getting Started with Development

### Initial Setup (One-time)

1. **Clone and Setup**
   ```bash
   cd sgspro
   npm install
   ```

2. **Configure Environment**
   - Copy `.env.example` to `.env` (already done)
   - Update database credentials if needed

3. **Setup Database**
   ```bash
   npx prisma db push
   npx prisma db seed
   ```

4. **Start Development**
   ```bash
   npm run dev
   ```

## Daily Development Workflow

### Morning Routine
```bash
# Pull latest changes (if working with team)
git pull

# Update dependencies if needed
npm install

# Start dev server
npm run dev

# Open Prisma Studio in another terminal
npx prisma studio
```

### Working on Features

#### 1. Database Changes
When you modify `prisma/schema.prisma`:

```bash
# Apply changes to database
npx prisma db push

# Regenerate Prisma Client
npx prisma generate

# Optional: Update seed data
npx prisma db seed
```

#### 2. Frontend Changes
- Edit files in `src/app/` or `src/components/`
- Save and see changes immediately (hot reload)
- Check console for errors

#### 3. Backend/API Changes
- Edit files in `src/app/api/` or server actions
- Changes apply on next request
- Check terminal for server logs

### Testing Changes

#### Test as Different Users
1. Open browser
2. Login as Owner: `owner@demo.com / password123`
3. Test Owner features
4. Logout and login as Engineer
5. Test Engineer features
6. Repeat for Worker

#### Quick Role Switching
Use browser profiles or incognito windows for multiple roles simultaneously.

## Code Organization

### Adding a New Page

```typescript
// src/app/new-page/page.tsx
import { auth } from '@/lib/auth';

export default async function NewPage() {
  const session = await auth();
  
  return (
    <div>
      <h1>New Page</h1>
      {/* Your content */}
    </div>
  );
}
```

### Adding a New Component

```typescript
// src/components/MyComponent.tsx
'use client'; // If using client-side features

export default function MyComponent() {
  return (
    <div className="card">
      {/* Your component */}
    </div>
  );
}
```

### Adding a New API Route

```typescript
// src/app/api/my-route/route.ts
import { NextResponse } from 'next/server';
import { auth } from '@/lib/auth';
import { prisma } from '@/lib/prisma';

export async function GET() {
  const session = await auth();
  
  if (!session) {
    return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
  }
  
  const data = await prisma.someModel.findMany();
  
  return NextResponse.json(data);
}
```

### Adding Database Models

1. Edit `prisma/schema.prisma`
2. Add your model:
   ```prisma
   model MyNewModel {
     id        String   @id @default(cuid())
     name      String
     createdAt DateTime @default(now())
   }
   ```
3. Apply changes:
   ```bash
   npx prisma db push
   ```

## Common Development Tasks

### Reset Everything
```bash
# Stop dev server (Ctrl+C)
# Delete database and recreate
npx prisma db push --force-reset
npx prisma db seed
npm run dev
```

### View Database
```bash
# Open Prisma Studio
npx prisma studio

# Navigate to http://localhost:5555
```

### Check Logs
- **Browser Console**: F12 or Cmd+Option+I
- **Terminal**: Where you ran `npm run dev`
- **Prisma Studio**: Shows database queries

### Clean Install
```bash
# Remove everything
rm -rf node_modules package-lock.json .next

# Reinstall
npm install

# Regenerate Prisma
npx prisma generate

# Start fresh
npm run dev
```

## Debugging Tips

### Server-Side Errors
- Check terminal where `npm run dev` is running
- Look for stack traces
- Check database connection
- Verify environment variables

### Client-Side Errors
- Open browser console (F12)
- Look for error messages
- Check network tab for failed requests

### Database Issues
```bash
# View database schema
npx prisma studio

# Check connections
# Make sure MySQL is running
docker-compose ps  # If using Docker

# Test connection
npx prisma db push --preview-feature
```

### Authentication Issues
- Clear browser cookies
- Check `.env` file for `NEXTAUTH_SECRET`
- Verify user exists in database
- Check password hash

## Git Workflow

### Before Committing
```bash
# Check what changed
git status

# Review changes
git diff

# Stage changes
git add .

# Commit with descriptive message
git commit -m "Add feature: description"

# Push to repository
git push
```

### Creating a Feature Branch
```bash
# Create and switch to new branch
git checkout -b feature/new-feature

# Make changes and commit
git add .
git commit -m "Implement new feature"

# Push branch
git push origin feature/new-feature
```

## Performance Optimization

### Development
- Use React DevTools
- Check console for warnings
- Monitor network requests
- Use Lighthouse for audits

### Database
- Add indexes to frequently queried fields
- Use `include` wisely in Prisma queries
- Check slow queries in Prisma Studio

### Frontend
- Use Server Components by default
- Add `'use client'` only when needed
- Optimize images with Next.js Image
- Lazy load heavy components

## Useful VS Code Extensions

- **Prisma** - Syntax highlighting for Prisma schema
- **ES7+ React/Redux/React-Native snippets** - Code snippets
- **Tailwind CSS IntelliSense** - Tailwind autocomplete
- **ESLint** - Code linting
- **Prettier** - Code formatting
- **GitLens** - Git integration

## Environment-Specific Notes

### Development
- Hot reload enabled
- Detailed error messages
- Prisma query logging
- No caching

### Production
- Optimized bundles
- Error boundaries
- Database connection pooling
- Proper caching

## Keyboard Shortcuts

### VS Code
- `Ctrl/Cmd + P` - Quick file open
- `Ctrl/Cmd + Shift + P` - Command palette
- `Ctrl/Cmd + B` - Toggle sidebar
- `Ctrl/Cmd + J` - Toggle terminal

### Browser DevTools
- `F12` or `Cmd+Option+I` - Open DevTools
- `Ctrl/Cmd + R` - Refresh
- `Ctrl/Cmd + Shift + R` - Hard refresh
- `Ctrl/Cmd + Shift + C` - Inspect element

## Best Practices

### Code Style
- Use TypeScript types
- Follow naming conventions
- Add comments for complex logic
- Keep components small and focused

### Database
- Always use Prisma for queries
- Never expose sensitive data
- Validate user input
- Use transactions for multi-step operations

### Security
- Never commit `.env` file
- Always validate user input
- Use proper authentication checks
- Sanitize data before display

### Performance
- Optimize database queries
- Use pagination for large lists
- Implement proper caching
- Minimize client-side JavaScript

## Troubleshooting Checklist

When something doesn't work:

1. [ ] Is the dev server running?
2. [ ] Is MySQL running?
3. [ ] Are environment variables correct?
4. [ ] Is Prisma Client generated?
5. [ ] Are dependencies installed?
6. [ ] Are there errors in console/terminal?
7. [ ] Is the browser cache cleared?
8. [ ] Is authentication working?

## Resources

- [Next.js Documentation](https://nextjs.org/docs)
- [Prisma Documentation](https://www.prisma.io/docs)
- [TailwindCSS Documentation](https://tailwindcss.com/docs)
- [NextAuth Documentation](https://next-auth.js.org/)

## Getting Help

1. Check the documentation files
2. Search existing issues
3. Check error messages carefully
4. Contact: SGS.dz.contact@gmail.com

---

**Happy Coding! 🚀**
