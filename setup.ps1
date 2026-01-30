# SGS Platform Setup Script for Windows
# Run this script in PowerShell to set up the platform

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  SkillGuide for Safety (SGS) Setup   " -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if Node.js is installed
Write-Host "Checking prerequisites..." -ForegroundColor Yellow
try {
    $nodeVersion = node --version
    Write-Host "✓ Node.js is installed: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ Node.js is not installed!" -ForegroundColor Red
    Write-Host "  Please install Node.js 18+ from https://nodejs.org" -ForegroundColor Yellow
    exit 1
}

# Check if npm is installed
try {
    $npmVersion = npm --version
    Write-Host "✓ npm is installed: $npmVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ npm is not installed!" -ForegroundColor Red
    exit 1
}

Write-Host ""

# Ask user for setup method
Write-Host "Choose setup method:" -ForegroundColor Cyan
Write-Host "1. Docker (Recommended - Easiest)" -ForegroundColor White
Write-Host "2. Local Development" -ForegroundColor White
Write-Host ""
$choice = Read-Host "Enter your choice (1 or 2)"

if ($choice -eq "1") {
    # Docker setup
    Write-Host ""
    Write-Host "Setting up with Docker..." -ForegroundColor Yellow
    
    # Check if Docker is installed
    try {
        $dockerVersion = docker --version
        Write-Host "✓ Docker is installed: $dockerVersion" -ForegroundColor Green
    } catch {
        Write-Host "✗ Docker is not installed!" -ForegroundColor Red
        Write-Host "  Please install Docker Desktop from https://www.docker.com/products/docker-desktop" -ForegroundColor Yellow
        exit 1
    }
    
    # Check if Docker Compose is installed
    try {
        $composeVersion = docker-compose --version
        Write-Host "✓ Docker Compose is installed: $composeVersion" -ForegroundColor Green
    } catch {
        Write-Host "✗ Docker Compose is not installed!" -ForegroundColor Red
        exit 1
    }
    
    Write-Host ""
    Write-Host "Starting Docker containers..." -ForegroundColor Yellow
    docker-compose up -d
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "========================================" -ForegroundColor Green
        Write-Host "  Setup Complete!" -ForegroundColor Green
        Write-Host "========================================" -ForegroundColor Green
        Write-Host ""
        Write-Host "The platform is starting up. Please wait 30-60 seconds for the database to initialize." -ForegroundColor Yellow
        Write-Host ""
        Write-Host "Access the platform at: http://localhost:3000" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "Demo Login Credentials:" -ForegroundColor Cyan
        Write-Host "  Owner:    owner@demo.com / password123" -ForegroundColor White
        Write-Host "  Engineer: engineer@demo.com / password123" -ForegroundColor White
        Write-Host "  Worker:   worker@demo.com / password123" -ForegroundColor White
        Write-Host ""
        Write-Host "Useful commands:" -ForegroundColor Yellow
        Write-Host "  View logs:       docker-compose logs -f" -ForegroundColor White
        Write-Host "  Stop platform:   docker-compose down" -ForegroundColor White
        Write-Host "  Restart:         docker-compose restart" -ForegroundColor White
        Write-Host ""
    } else {
        Write-Host "✗ Failed to start Docker containers!" -ForegroundColor Red
        Write-Host "  Check the error messages above for details." -ForegroundColor Yellow
        exit 1
    }
    
} elseif ($choice -eq "2") {
    # Local development setup
    Write-Host ""
    Write-Host "Setting up for local development..." -ForegroundColor Yellow
    
    # Check if .env file exists
    if (-not (Test-Path ".env")) {
        Write-Host "✓ Creating .env file from template..." -ForegroundColor Green
        Copy-Item ".env.example" ".env"
    } else {
        Write-Host "✓ .env file already exists" -ForegroundColor Green
    }
    
    Write-Host ""
    Write-Host "Installing dependencies..." -ForegroundColor Yellow
    npm install
    
    if ($LASTEXITCODE -ne 0) {
        Write-Host "✗ Failed to install dependencies!" -ForegroundColor Red
        exit 1
    }
    
    Write-Host ""
    Write-Host "Database Setup:" -ForegroundColor Cyan
    Write-Host "Before continuing, make sure MySQL is installed and running." -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Create the database with these commands in MySQL:" -ForegroundColor White
    Write-Host "  CREATE DATABASE sgspro;" -ForegroundColor Gray
    Write-Host "  CREATE USER 'sgspro_user'@'localhost' IDENTIFIED BY 'sgspro_pass_2024';" -ForegroundColor Gray
    Write-Host "  GRANT ALL PRIVILEGES ON sgspro.* TO 'sgspro_user'@'localhost';" -ForegroundColor Gray
    Write-Host "  FLUSH PRIVILEGES;" -ForegroundColor Gray
    Write-Host ""
    
    $continue = Read-Host "Have you created the database? (y/n)"
    
    if ($continue -eq "y" -or $continue -eq "Y") {
        Write-Host ""
        Write-Host "Initializing database..." -ForegroundColor Yellow
        npx prisma db push
        
        if ($LASTEXITCODE -eq 0) {
            Write-Host "✓ Database schema created" -ForegroundColor Green
            
            Write-Host ""
            Write-Host "Seeding database with demo data..." -ForegroundColor Yellow
            npx prisma db seed
            
            if ($LASTEXITCODE -eq 0) {
                Write-Host "✓ Database seeded successfully" -ForegroundColor Green
                
                Write-Host ""
                Write-Host "========================================" -ForegroundColor Green
                Write-Host "  Setup Complete!" -ForegroundColor Green
                Write-Host "========================================" -ForegroundColor Green
                Write-Host ""
                Write-Host "Start the development server with:" -ForegroundColor Cyan
                Write-Host "  npm run dev" -ForegroundColor White
                Write-Host ""
                Write-Host "Then access the platform at: http://localhost:3000" -ForegroundColor Cyan
                Write-Host ""
                Write-Host "Demo Login Credentials:" -ForegroundColor Cyan
                Write-Host "  Owner:    owner@demo.com / password123" -ForegroundColor White
                Write-Host "  Engineer: engineer@demo.com / password123" -ForegroundColor White
                Write-Host "  Worker:   worker@demo.com / password123" -ForegroundColor White
                Write-Host ""
                Write-Host "Database Management:" -ForegroundColor Yellow
                Write-Host "  View database:  npx prisma studio" -ForegroundColor White
                Write-Host "  Reset database: npx prisma db push --force-reset" -ForegroundColor White
                Write-Host ""
                
                $startNow = Read-Host "Start the development server now? (y/n)"
                if ($startNow -eq "y" -or $startNow -eq "Y") {
                    Write-Host ""
                    Write-Host "Starting development server..." -ForegroundColor Yellow
                    npm run dev
                }
            } else {
                Write-Host "✗ Failed to seed database!" -ForegroundColor Red
                Write-Host "  You can try again later with: npx prisma db seed" -ForegroundColor Yellow
            }
        } else {
            Write-Host "✗ Failed to create database schema!" -ForegroundColor Red
            Write-Host "  Check your database connection in .env file" -ForegroundColor Yellow
        }
    } else {
        Write-Host ""
        Write-Host "Please create the database first, then run this script again." -ForegroundColor Yellow
        Write-Host "Or manually run:" -ForegroundColor Yellow
        Write-Host "  npx prisma db push" -ForegroundColor White
        Write-Host "  npx prisma db seed" -ForegroundColor White
        Write-Host "  npm run dev" -ForegroundColor White
    }
    
} else {
    Write-Host "Invalid choice. Please run the script again and choose 1 or 2." -ForegroundColor Red
    exit 1
}
