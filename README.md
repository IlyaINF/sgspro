# SkillGuide for Safety (SGS)

**Professional B2B SaaS Educational Platform for Industrial Safety Training**

[![Next.js](https://img.shields.io/badge/Next.js-14-black)](https://nextjs.org/)
[![TypeScript](https://img.shields.io/badge/TypeScript-5-blue)](https://www.typescriptlang.org/)
[![Prisma](https://img.shields.io/badge/Prisma-5-2D3748)](https://www.prisma.io/)
[![MySQL](https://img.shields.io/badge/MySQL-8-4479A1)](https://www.mysql.com/)
[![TailwindCSS](https://img.shields.io/badge/TailwindCSS-3-38B2AC)](https://tailwindcss.com/)

## 📋 Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Tech Stack](#tech-stack)
- [Architecture](#architecture)
- [Getting Started](#getting-started)
- [Configuration](#configuration)
- [Database Schema](#database-schema)
- [User Roles](#user-roles)
- [Deployment](#deployment)
- [API Documentation](#api-documentation)
- [Contributing](#contributing)

## 🎯 Overview

SkillGuide for Safety (SGS) is a comprehensive B2B SaaS platform designed for industrial companies to train their employees on operational tasks, occupational health & safety standards, and internal procedures. The platform combines structured training, mandatory assessments, performance analytics, and internal corporate communication into a single, professional, and scalable solution.

### Mission

Reduce workplace accidents, standardize safety knowledge, and ensure that every worker is trained, evaluated, and informed according to their role inside the organization.

## ✨ Features

### 🎓 Training & Education
- **Structured Courses**: Multi-video courses with comprehensive safety training
- **Video Player**: Custom video player with first-watch restrictions and progress tracking
- **Quizzes**: Multiple question types with passing thresholds and detailed feedback
- **Certificates**: Automated certificate generation upon course completion
- **Progress Tracking**: Real-time monitoring of video completion and quiz performance

### 👥 Role-Based Access Control
- **Owner/Manager**: KPI dashboard, department management, subscription control
- **Safety Engineer**: Course creation, video upload, quiz builder, progress monitoring
- **Worker**: Mobile-first interface, course access, certificate viewing

### 📊 Analytics & Reporting
- **Completion Rates**: Track course and video completion across departments
- **Performance Monitoring**: Identify top and bottom performers
- **Compliance Tracking**: Ensure mandatory training completion
- **Department Analytics**: View progress by organizational unit

### 💬 Internal Communication
- **News Feed**: Company announcements and updates
- **Safety Alerts**: Urgent warnings and critical information
- **Priority Levels**: Normal, high, and urgent message classifications

### 🔒 Security & Compliance
- **NextAuth Authentication**: Secure credential-based authentication
- **Role-Based Authorization**: Granular permission control
- **Audit Trails**: Track user activity and training completion
- **Data Encryption**: Secure storage of sensitive information

### ☁️ Flexible Storage
- **Local Storage**: Default file storage option
- **Amazon S3**: Cloud storage integration
- **Scaleway**: European cloud provider support
- **Configurable**: Easy switching between providers

## 🛠 Tech Stack

### Frontend
- **Next.js 14**: React framework with App Router
- **TypeScript**: Type-safe development
- **TailwindCSS**: Utility-first CSS framework
- **Lucide Icons**: Modern icon library

### Backend
- **Next.js API Routes**: Serverless API endpoints
- **Prisma ORM**: Type-safe database client
- **MySQL**: Relational database
- **NextAuth**: Authentication library

### Infrastructure
- **Docker**: Containerization
- **Docker Compose**: Multi-container orchestration
- **Vercel**: Deployment platform (optional)

## 🏗 Architecture

```
sgspro/
├── src/
│   ├── app/                    # Next.js App Router
│   │   ├── (auth)/            # Authentication pages
│   │   ├── dashboard/         # Dashboard layouts and pages
│   │   │   ├── owner/         # Owner-specific pages
│   │   │   ├── engineer/      # Engineer-specific pages
│   │   │   └── worker/        # Worker-specific pages
│   │   ├── api/               # API routes
│   │   └── globals.css        # Global styles
│   ├── components/            # Reusable components
│   │   └── dashboard/         # Dashboard-specific components
│   └── lib/                   # Utility functions
│       ├── auth.ts            # Authentication configuration
│       ├── prisma.ts          # Prisma client
│       └── storage.ts         # Storage service abstraction
├── prisma/
│   ├── schema.prisma          # Database schema
│   └── seed.ts                # Database seeding
├── public/                    # Static assets
├── Dockerfile                 # Docker configuration
├── docker-compose.yml         # Docker Compose setup
└── package.json               # Dependencies
```

## 🚀 Getting Started

### Prerequisites

- Node.js 18+ 
- MySQL 8+
- npm or yarn

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd sgspro
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Set up environment variables**
   ```bash
   cp .env.example .env
   ```
   
   Edit `.env` and configure your settings:
   ```env
   DATABASE_URL="mysql://user:password@localhost:3306/sgspro"
   NEXTAUTH_SECRET="your-secret-key"
   STORAGE_PROVIDER="local"
   ```

4. **Set up the database**
   ```bash
   npx prisma db push
   npx prisma db seed
   ```

5. **Run the development server**
   ```bash
   npm run dev
   ```

6. **Open your browser**
   Navigate to [http://localhost:3000](http://localhost:3000)

### Demo Credentials

After seeding the database, you can login with:

- **Owner**: `owner@demo.com` / `password123`
- **Safety Engineer**: `engineer@demo.com` / `password123`
- **Worker**: `worker@demo.com` / `password123`

## ⚙️ Configuration

### Environment Variables

| Variable | Description | Default | Required |
|----------|-------------|---------|----------|
| `DATABASE_URL` | MySQL connection string | - | Yes |
| `NEXTAUTH_URL` | Application URL | `http://localhost:3000` | Yes |
| `NEXTAUTH_SECRET` | NextAuth secret key | - | Yes |
| `STORAGE_PROVIDER` | Storage type (`local`, `s3`, `scaleway`) | `local` | Yes |
| `STORAGE_LOCAL_PATH` | Local storage path | `./uploads` | No |
| `AWS_ACCESS_KEY_ID` | AWS S3 access key | - | If using S3 |
| `AWS_SECRET_ACCESS_KEY` | AWS S3 secret key | - | If using S3 |
| `AWS_S3_BUCKET` | AWS S3 bucket name | - | If using S3 |
| `SCALEWAY_ACCESS_KEY` | Scaleway access key | - | If using Scaleway |
| `SCALEWAY_SECRET_KEY` | Scaleway secret key | - | If using Scaleway |
| `SCALEWAY_BUCKET` | Scaleway bucket name | - | If using Scaleway |

### Storage Configuration

#### Local Storage (Default)
```env
STORAGE_PROVIDER=local
STORAGE_LOCAL_PATH=./uploads
```

#### Amazon S3
```env
STORAGE_PROVIDER=s3
AWS_ACCESS_KEY_ID=your_access_key
AWS_SECRET_ACCESS_KEY=your_secret_key
AWS_REGION=us-east-1
AWS_S3_BUCKET=your_bucket_name
```

#### Scaleway Object Storage
```env
STORAGE_PROVIDER=scaleway
SCALEWAY_ACCESS_KEY=your_access_key
SCALEWAY_SECRET_KEY=your_secret_key
SCALEWAY_REGION=fr-par
SCALEWAY_BUCKET=your_bucket_name
SCALEWAY_ENDPOINT=https://s3.fr-par.scw.cloud
```

## 🗄 Database Schema

### Core Models

- **Company**: Organization information and subscription details
- **Department**: Organizational units within companies
- **User**: System users with role-based access
- **Course**: Training courses with videos and quizzes
- **Video**: Course video content with progress tracking
- **Quiz**: Course assessments with questions
- **Certificate**: Issued upon course completion
- **News**: Internal communications and announcements

### User Roles

```typescript
enum UserRole {
  OWNER          // Full company access, KPI dashboard
  SAFETY_ENGINEER // Course management, progress monitoring
  WORKER         // Course access, certificate viewing
}
```

## 👥 User Roles

### Owner / Company Manager
- View company-wide KPIs and statistics
- Manage departments and organizational structure
- Access high-level reports and analytics
- Control subscriptions and user accounts
- Monitor overall compliance status

### Safety Engineer / Instructor
- Create, edit, and publish training courses
- Upload and manage video content
- Build quizzes with multiple question types
- Monitor worker progress and performance
- Post safety announcements and news
- Identify training gaps and top performers

### Worker
- Access assigned training courses
- Watch videos with progress tracking
- Complete mandatory quizzes
- View earned certificates
- Read company news and safety alerts
- Mobile-first responsive interface

## 🐳 Docker Deployment

### Using Docker Compose (Recommended)

1. **Configure environment variables**
   Create a `.env` file with your settings

2. **Start the services**
   ```bash
   docker-compose up -d
   ```

3. **Access the application**
   Navigate to [http://localhost:3000](http://localhost:3000)

### Manual Docker Build

```bash
# Build the image
docker build -t sgspro:latest .

# Run MySQL
docker run -d \
  --name sgspro_db \
  -e MYSQL_ROOT_PASSWORD=password \
  -e MYSQL_DATABASE=sgspro \
  -p 3306:3306 \
  mysql:8.0

# Run the application
docker run -d \
  --name sgspro_app \
  --link sgspro_db:db \
  -e DATABASE_URL="mysql://root:password@db:3306/sgspro" \
  -p 3000:3000 \
  sgspro:latest
```

## 📚 API Documentation

### Authentication
- `POST /api/auth/signin` - User login
- `POST /api/auth/signout` - User logout

### Courses
- `GET /api/courses` - List courses
- `GET /api/courses/[id]` - Get course details
- `POST /api/courses` - Create course (Engineer only)
- `PUT /api/courses/[id]` - Update course (Engineer only)
- `DELETE /api/courses/[id]` - Delete course (Engineer only)

### Progress
- `GET /api/progress/[courseId]` - Get user progress
- `POST /api/progress/video` - Update video progress
- `POST /api/progress/quiz` - Submit quiz attempt

### Certificates
- `GET /api/certificates` - List user certificates
- `GET /api/certificates/[id]` - Download certificate

## 🌐 Internationalization

SGS supports multiple languages with RTL (Right-to-Left) support:

- **English** (Default)
- **French**
- **Arabic** (RTL)

## 🔐 Security Considerations

- All passwords are hashed using bcrypt
- Session management via NextAuth with JWT
- Role-based middleware protection
- SQL injection prevention via Prisma ORM
- XSS protection via React
- CSRF protection built into NextAuth

## 📱 PWA Support

The platform is configured as a Progressive Web App:

- Offline video caching
- Background sync for progress
- Install on mobile devices
- Push notifications for safety alerts

## 🧪 Testing

```bash
# Run unit tests
npm test

# Run E2E tests
npm run test:e2e

# Run linting
npm run lint
```

## 📈 Performance Optimization

- Image optimization via Next.js
- Video streaming and chunking
- Database query optimization
- CDN for static assets
- Lazy loading of components
- Server-side rendering for SEO

## 🤝 Contributing

We welcome contributions! Please follow these steps:

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Write tests
5. Submit a pull request

## 📄 License

This project is proprietary software for SkillGuide for Safety.

## 📞 Contact

**Email**: SGS.dz.contact@gmail.com  
**Phone**: 0558215240  
**Address**: Skikda – University of 20 August 1955, Institute of Technical and Applied Sciences

## 🙏 Acknowledgments

Built with modern web technologies to serve the industrial safety training community.

---

**Train. Protect. Empower Your Workforce.**
