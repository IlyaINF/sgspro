# Database Setup Instructions

## Current Status
MySQL is being installed via winget. Please wait for the installation to complete.

## After MySQL Installation Completes

### Step 1: Start MySQL Service
```powershell
# Start the MySQL service
Start-Service -Name MySQL84

# Or check service status
Get-Service -Name MySQL84
```

### Step 2: Set Root Password
```powershell
# Connect to MySQL (it will prompt for password)
mysql -u root -p

# Once connected, set the password
ALTER USER 'root'@'localhost' IDENTIFIED BY 'sgspro_root_pass_2024';
FLUSH PRIVILEGES;
EXIT;
```

### Step 3: Create Database
```powershell
# Connect with the new password
mysql -u root -p

# Create the database
CREATE DATABASE sgspro;
EXIT;
```

### Step 4: Run Migrations
```powershell
# In your project directory
npx prisma migrate dev --name init
npx prisma db seed
```

### Step 5: Start the App
```powershell
npm run dev
```

## Alternative: Use Docker Desktop

If the MySQL installation has issues, you can install Docker Desktop instead:

1. Download Docker Desktop: https://www.docker.com/products/docker-desktop/
2. Install and start Docker Desktop
3. Run: `docker compose up -d db`
4. Wait for database to be healthy
5. Run: `npx prisma migrate deploy && npx prisma db seed`
6. Run: `npm run dev`

## Quick Test After Setup

```powershell
# Test database connection
npx prisma db push
```

## Troubleshooting

### If MySQL service won't start:
```powershell
# Check if port 3306 is already in use
netstat -ano | findstr :3306

# If something is using it, kill that process or change the port in .env
```

### If you get connection errors:
1. Verify MySQL service is running: `Get-Service MySQL84`
2. Check password in .env matches what you set
3. Verify database exists: `mysql -u root -p -e "SHOW DATABASES;"`

## Current Configuration

- Database: MySQL 8.4
- Host: localhost
- Port: 3306
- Database Name: sgspro
- Username: root
- Password: sgspro_root_pass_2024

This is stored in your `.env` file:
```
DATABASE_URL=mysql://root:sgspro_root_pass_2024@localhost:3306/sgspro
```
