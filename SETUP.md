# SGS Platform Setup Guide

## Quick Start Guide

### Option 1: Docker Deployment (Recommended)

This is the easiest way to get started with SGS.

#### Prerequisites
- Docker Desktop installed
- Docker Compose installed

#### Steps

1. **Clone and navigate to the project**
   ```bash
   cd sgspro
   ```

2. **Configure environment**
   The `.env` file is already configured with default values. For production, update:
   - `MYSQL_ROOT_PASSWORD`
   - `MYSQL_PASSWORD`
   - `NEXTAUTH_SECRET`

3. **Start the platform**
   ```bash
   docker-compose up -d
   ```

4. **Wait for services to be ready** (about 30-60 seconds)
   Check status:
   ```bash
   docker-compose ps
   ```

5. **Access the platform**
   Open your browser and navigate to: http://localhost:3000

6. **Login with demo credentials**
   - **Owner**: `owner@demo.com` / `password123`
   - **Safety Engineer**: `engineer@demo.com` / `password123`
   - **Worker**: `worker@demo.com` / `password123`

#### Docker Commands

```bash
# View logs
docker-compose logs -f app

# Stop services
docker-compose down

# Restart services
docker-compose restart

# Remove all data (caution!)
docker-compose down -v
```

---

### Option 2: Local Development Setup

For development and customization.

#### Prerequisites
- Node.js 18+ installed
- MySQL 8+ installed and running
- npm or yarn

#### Steps

1. **Install dependencies**
   ```bash
   npm install
   ```

2. **Configure database**
   
   Create a MySQL database:
   ```sql
   CREATE DATABASE sgspro;
   CREATE USER 'sgspro_user'@'localhost' IDENTIFIED BY 'sgspro_pass_2024';
   GRANT ALL PRIVILEGES ON sgspro.* TO 'sgspro_user'@'localhost';
   FLUSH PRIVILEGES;
   ```

3. **Update environment file**
   
   The `.env` file should have:
   ```env
   DATABASE_URL="mysql://sgspro_user:sgspro_pass_2024@localhost:3306/sgspro"
   ```

4. **Initialize database**
   ```bash
   npx prisma db push
   npx prisma db seed
   ```

5. **Start development server**
   ```bash
   npm run dev
   ```

6. **Access the platform**
   Open: http://localhost:3000

---

## Database Management

### View Database in Browser
```bash
npx prisma studio
```
This opens a visual database editor at http://localhost:5555

### Reset Database
```bash
npx prisma db push --force-reset
npx prisma db seed
```

### Backup Database
```bash
# Using Docker
docker exec sgspro_db mysqldump -u sgspro_user -psgspro_pass_2024 sgspro > backup.sql

# Using local MySQL
mysqldump -u sgspro_user -psgspro_pass_2024 sgspro > backup.sql
```

### Restore Database
```bash
# Using Docker
docker exec -i sgspro_db mysql -u sgspro_user -psgspro_pass_2024 sgspro < backup.sql

# Using local MySQL
mysql -u sgspro_user -psgspro_pass_2024 sgspro < backup.sql
```

---

## Configuration

### Storage Providers

#### Local Storage (Default)
```env
STORAGE_PROVIDER=local
STORAGE_LOCAL_PATH=./uploads
```
Files are stored in the `uploads/` directory.

#### Amazon S3
```env
STORAGE_PROVIDER=s3
AWS_ACCESS_KEY_ID=your_key
AWS_SECRET_ACCESS_KEY=your_secret
AWS_REGION=us-east-1
AWS_S3_BUCKET=your_bucket
```

#### Scaleway Object Storage
```env
STORAGE_PROVIDER=scaleway
SCALEWAY_ACCESS_KEY=your_key
SCALEWAY_SECRET_KEY=your_secret
SCALEWAY_REGION=fr-par
SCALEWAY_BUCKET=your_bucket
SCALEWAY_ENDPOINT=https://s3.fr-par.scw.cloud
```

---

## Production Deployment

### Security Checklist

Before deploying to production:

1. **Change all default passwords**
   - MySQL root password
   - MySQL user password
   - Demo user passwords

2. **Generate secure secrets**
   ```bash
   # Generate NEXTAUTH_SECRET
   openssl rand -base64 32
   ```

3. **Update environment variables**
   - Set `NEXTAUTH_URL` to your domain
   - Configure production database
   - Set up production storage (S3/Scaleway)

4. **Enable HTTPS**
   - Use a reverse proxy (Nginx/Caddy)
   - Configure SSL certificates

### Recommended Production Stack

```
[Internet] 
    ↓
[Load Balancer / CDN]
    ↓
[Nginx/Caddy (SSL termination)]
    ↓
[SGS Application (Docker)]
    ↓
[MySQL Database]
    ↓
[S3/Scaleway Storage]
```

### Environment Variables for Production

```env
# Database
DATABASE_URL="mysql://user:password@db_host:3306/sgspro"

# Application
NEXTAUTH_URL="https://yourdomain.com"
NEXTAUTH_SECRET="your-secure-random-secret"

# Storage (recommended: S3 or Scaleway)
STORAGE_PROVIDER=s3
AWS_ACCESS_KEY_ID=your_key
AWS_SECRET_ACCESS_KEY=your_secret
AWS_REGION=us-east-1
AWS_S3_BUCKET=your_bucket

# Email (for future notifications)
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USER=your_email
SMTP_PASSWORD=your_password
```

---

## Troubleshooting

### Database Connection Errors

**Error**: "Can't connect to MySQL server"

**Solution**:
1. Check MySQL is running:
   ```bash
   # Docker
   docker-compose ps
   
   # Local
   sudo systemctl status mysql
   ```

2. Verify credentials in `.env`
3. Check firewall settings

### Port Already in Use

**Error**: "Port 3000 is already allocated"

**Solution**:
```bash
# Find process using port 3000
lsof -i :3000

# Kill the process
kill -9 <PID>

# Or change the port in docker-compose.yml
APP_PORT=3001
```

### Prisma Client Issues

**Error**: "Prisma Client is not generated"

**Solution**:
```bash
npx prisma generate
```

### Seed Data Not Loading

**Solution**:
```bash
# Reset and re-seed
npx prisma db push --force-reset
npx prisma db seed
```

---

## Support

For technical support:
- **Email**: SGS.dz.contact@gmail.com
- **Phone**: 0558215240

For documentation and updates:
- Check the README.md file
- Review the overview.md in `.copilot/` folder

---

## Demo Data

After seeding, you'll have:
- 1 Demo company
- 3 Departments
- 6 Users (1 Owner, 1 Engineer, 4 Workers)
- 5 Training courses
- 20+ Videos
- 5 Quizzes with questions
- Sample progress data
- News announcements

---

**Train. Protect. Empower Your Workforce.**
