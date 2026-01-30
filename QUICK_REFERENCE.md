# SGS Quick Reference Guide

## 🚀 Quick Start Commands

### Development
```bash
# Install dependencies
npm install

# Run database migrations
npx prisma db push

# Seed database with demo data
npx prisma db seed

# Start development server
npm run dev

# Open Prisma Studio (database viewer)
npx prisma studio
```

### Docker
```bash
# Start all services
docker-compose up -d

# View logs
docker-compose logs -f app

# Stop services
docker-compose down

# Restart services
docker-compose restart

# Remove all containers and data
docker-compose down -v
```

## 🔐 Demo Login Credentials

| Role | Email | Password |
|------|-------|----------|
| **Owner** | owner@demo.com | password123 |
| **Safety Engineer** | engineer@demo.com | password123 |
| **Worker** | worker@demo.com | password123 |

## 📱 Available Routes

### Public Routes
- `/` - Landing page
- `/login` - User login
- `/register` - Registration options
- `/contact` - Contact form

### Owner Routes
- `/dashboard/owner` - KPI overview
- `/dashboard/owner/departments` - Department management
- `/dashboard/owner/reports` - Reports
- `/dashboard/owner/settings` - Settings

### Safety Engineer Routes
- `/dashboard/engineer` - Dashboard
- `/dashboard/engineer/courses` - Course management
- `/dashboard/engineer/courses/new` - Create course
- `/dashboard/engineer/progress` - Progress monitoring
- `/dashboard/engineer/news` - News management

### Worker Routes
- `/dashboard/worker` - My courses
- `/dashboard/worker/courses/[id]` - Course detail
- `/dashboard/worker/certificates` - Certificates
- `/dashboard/worker/news` - News feed

## 🗄 Database Commands

```bash
# Push schema changes
npx prisma db push

# Reset database
npx prisma db push --force-reset

# Seed database
npx prisma db seed

# Generate Prisma Client
npx prisma generate

# Open Prisma Studio
npx prisma studio
```

## 🔧 Environment Variables Quick Reference

```env
# Database
DATABASE_URL="mysql://user:password@localhost:3306/sgspro"

# Authentication
NEXTAUTH_URL="http://localhost:3000"
NEXTAUTH_SECRET="your-secret-key"

# Storage (choose one)
STORAGE_PROVIDER="local"  # or "s3" or "scaleway"
STORAGE_LOCAL_PATH="./uploads"

# AWS S3 (if using S3)
AWS_ACCESS_KEY_ID="your-key"
AWS_SECRET_ACCESS_KEY="your-secret"
AWS_S3_BUCKET="your-bucket"

# Scaleway (if using Scaleway)
SCALEWAY_ACCESS_KEY="your-key"
SCALEWAY_SECRET_KEY="your-secret"
SCALEWAY_BUCKET="your-bucket"
```

## 📦 npm Scripts

```bash
npm run dev        # Start development server
npm run build      # Build for production
npm start          # Start production server
npm run lint       # Run ESLint
npx prisma studio  # Open database GUI
npx prisma db push # Update database schema
```

## 🐛 Troubleshooting

### "Can't connect to MySQL"
```bash
# Check MySQL is running
docker-compose ps  # If using Docker

# Or start MySQL locally
sudo systemctl start mysql  # Linux
brew services start mysql   # macOS
```

### "Prisma Client not generated"
```bash
npx prisma generate
```

### "Port 3000 already in use"
```bash
# Find process using port 3000
lsof -i :3000  # macOS/Linux
netstat -ano | findstr :3000  # Windows

# Kill the process or use different port
```

### "Module not found"
```bash
# Clean install
rm -rf node_modules package-lock.json
npm install
```

## 📊 Database Structure Quick View

### Main Tables
- `Company` - Organization data
- `User` - All users (Owner, Engineer, Worker)
- `Department` - Organizational units
- `Course` - Training courses
- `Video` - Course videos
- `Quiz` - Course assessments
- `Question` - Quiz questions
- `VideoProgress` - User video progress
- `QuizAttempt` - Quiz submissions
- `Certificate` - Issued certificates
- `News` - Internal communications

## 🎨 Color Palette

```css
Primary Blue: #0B3D91
Safety Orange: #F5A623
Success Green: #22c55e
Error Red: #ef4444
Warning Yellow: #eab308
```

## 📁 Important Directories

```
src/app/         - Pages and routes
src/components/  - Reusable components
src/lib/         - Utility functions
prisma/          - Database schema and seeds
public/          - Static assets
uploads/         - Local file storage (if using local)
```

## 🔑 Key Files

```
.env                   - Environment configuration
prisma/schema.prisma   - Database schema
src/lib/auth.ts        - Authentication config
src/lib/storage.ts     - Storage service
src/middleware.ts      - Route protection
docker-compose.yml     - Docker setup
```

## 💡 Pro Tips

1. **Use Prisma Studio** for easy database management
   ```bash
   npx prisma studio
   ```

2. **Reset database quickly**
   ```bash
   npx prisma db push --force-reset && npx prisma db seed
   ```

3. **Check logs in Docker**
   ```bash
   docker-compose logs -f app
   ```

4. **View database schema**
   Open `prisma/schema.prisma` in your editor

5. **Hot reload is automatic** - just save your files

## 📞 Quick Links

- **Documentation**: See README.md
- **Setup Guide**: See SETUP.md
- **Architecture**: See ARCHITECTURE.md
- **Implementation**: See IMPLEMENTATION_SUMMARY.md

## 🆘 Need Help?

**Email**: SGS.dz.contact@gmail.com  
**Phone**: 0558215240

---

**Quick Tip**: Bookmark this page for fast reference during development!
