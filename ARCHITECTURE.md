# SGS Platform Architecture

## System Overview

SkillGuide for Safety (SGS) is a modern, full-stack B2B SaaS platform built with a monolithic architecture using Next.js 14 with the App Router pattern. The system follows enterprise-level best practices for security, scalability, and maintainability.

## Architecture Diagram

```
┌─────────────────────────────────────────────────────────────┐
│                        CLIENT LAYER                          │
├─────────────────────────────────────────────────────────────┤
│  • Web Browser (Desktop/Mobile)                             │
│  • Progressive Web App (PWA)                                │
│  • Responsive UI (TailwindCSS)                              │
└─────────────────────────────────────────────────────────────┘
                           ↓ HTTPS
┌─────────────────────────────────────────────────────────────┐
│                   PRESENTATION LAYER                         │
├─────────────────────────────────────────────────────────────┤
│  Next.js 14 App Router                                      │
│  ├─ Server Components (RSC)                                 │
│  ├─ Client Components (React)                               │
│  ├─ Server Actions                                          │
│  └─ Middleware (Auth & Route Protection)                    │
└─────────────────────────────────────────────────────────────┘
                           ↓
┌─────────────────────────────────────────────────────────────┐
│                    AUTHENTICATION LAYER                      │
├─────────────────────────────────────────────────────────────┤
│  NextAuth v5                                                │
│  ├─ Credentials Provider                                    │
│  ├─ JWT Session Strategy                                    │
│  ├─ Role-Based Access Control (RBAC)                        │
│  └─ Bcrypt Password Hashing                                 │
└─────────────────────────────────────────────────────────────┘
                           ↓
┌─────────────────────────────────────────────────────────────┐
│                     BUSINESS LOGIC LAYER                     │
├─────────────────────────────────────────────────────────────┤
│  API Routes & Server Actions                                │
│  ├─ Course Management                                       │
│  ├─ Video Progress Tracking                                 │
│  ├─ Quiz Evaluation                                         │
│  ├─ Certificate Generation                                  │
│  ├─ News Management                                         │
│  └─ User Management                                         │
└─────────────────────────────────────────────────────────────┘
                           ↓
┌─────────────────────────────────────────────────────────────┐
│                      DATA ACCESS LAYER                       │
├─────────────────────────────────────────────────────────────┤
│  Prisma ORM                                                 │
│  ├─ Type-safe Queries                                       │
│  ├─ Migration Management                                    │
│  ├─ Connection Pooling                                      │
│  └─ Query Optimization                                      │
└─────────────────────────────────────────────────────────────┘
                           ↓
┌───────────────────────────────┬─────────────────────────────┐
│      DATABASE LAYER           │      STORAGE LAYER          │
├───────────────────────────────┼─────────────────────────────┤
│  MySQL 8.0                    │  Configurable Storage       │
│  ├─ Relational Data           │  ├─ Local Filesystem        │
│  ├─ ACID Compliance           │  ├─ Amazon S3               │
│  ├─ Indexes & Optimization    │  └─ Scaleway Object Storage │
│  └─ Backup & Recovery         │                             │
└───────────────────────────────┴─────────────────────────────┘
```

## Technology Stack

### Frontend
- **Next.js 14**: React framework with App Router, Server Components, and Server Actions
- **React 18**: UI library with latest features (Suspense, Transitions)
- **TypeScript**: Type-safe development and better IDE support
- **TailwindCSS**: Utility-first CSS framework for rapid UI development
- **Lucide Icons**: Modern, customizable icon library

### Backend
- **Next.js API Routes**: RESTful API endpoints
- **Server Actions**: Direct server-side function calls from client
- **Prisma ORM**: Type-safe database client with migrations
- **NextAuth v5**: Authentication and session management
- **Bcrypt**: Password hashing and verification

### Database
- **MySQL 8.0**: Robust relational database
- **Prisma Schema**: Database modeling and migrations
- **Indexes**: Optimized queries for performance

### Storage
- **Local Storage**: Default file storage (development)
- **AWS S3**: Cloud object storage (production)
- **Scaleway**: European cloud provider alternative

### DevOps
- **Docker**: Containerization
- **Docker Compose**: Multi-container orchestration
- **Git**: Version control

## Design Patterns

### 1. Repository Pattern
Data access is centralized through Prisma ORM, providing a consistent interface for database operations.

### 2. Service Layer Pattern
Business logic is separated into service modules (storage service, auth service) for reusability and testability.

### 3. Middleware Pattern
Authentication and authorization logic is handled by Next.js middleware for route protection.

### 4. Server-Side Rendering (SSR)
Dynamic pages are rendered on the server for better SEO and initial load performance.

### 5. Component Composition
UI is built with reusable, composable React components following atomic design principles.

## Security Architecture

### Authentication Flow
```
1. User enters credentials → Login page
2. Credentials sent to NextAuth → Server-side validation
3. User record fetched from database → Prisma query
4. Password compared with bcrypt → Hash comparison
5. JWT token generated → Signed with secret
6. Token stored in HTTP-only cookie → Secure storage
7. Subsequent requests include token → Middleware validates
```

### Authorization Model
- **Owner**: Full company access, all features
- **Safety Engineer**: Course management, progress monitoring, news posting
- **Worker**: Course access, certificate viewing, read-only news

### Security Measures
- Password hashing with bcrypt (10 rounds)
- HTTP-only cookies for session tokens
- JWT token expiration
- CSRF protection via NextAuth
- SQL injection prevention via Prisma parameterized queries
- XSS protection via React's automatic escaping
- Role-based middleware protection
- Secure storage configuration options

## Data Model

### Core Entities

**Company** (1:N relationships)
- Users
- Departments
- Courses
- News

**User** (N:1 relationships)
- Company
- Department
- Video Progress
- Quiz Attempts
- Certificates

**Course** (1:N relationships)
- Videos
- Quiz
- Certificates

**Video** (1:N relationships)
- Video Progress

**Quiz** (1:N relationships)
- Questions
- Quiz Attempts

## Performance Optimization

### Frontend Optimization
- Server Components for reduced JavaScript bundle
- Image optimization via Next.js Image component
- Code splitting and lazy loading
- Debounced search inputs
- Optimistic UI updates

### Backend Optimization
- Database query optimization with indexes
- Prisma connection pooling
- Efficient data fetching with includes/select
- Server-side data fetching and caching
- Pagination for large datasets

### Storage Optimization
- CDN for static assets (when using S3/Scaleway)
- Video streaming and chunking
- Efficient file upload handling
- Pre-signed URLs for direct uploads

## Scalability Considerations

### Horizontal Scaling
- Stateless Next.js application (scales via load balancer)
- Database read replicas for read-heavy workloads
- CDN for global content delivery
- Object storage for unlimited file storage

### Vertical Scaling
- Database connection pooling
- Efficient queries and indexes
- Caching strategies (Redis - future)
- Background job processing (future)

## Monitoring & Logging

### Application Monitoring
- Next.js built-in error reporting
- Custom error boundaries
- API response time tracking
- User activity logging

### Database Monitoring
- Query performance analysis
- Connection pool monitoring
- Slow query logging
- Backup automation

## Deployment Architecture

### Development Environment
```
Local Machine
├─ Next.js Dev Server (Port 3000)
├─ MySQL Database (Port 3306)
└─ Local File Storage
```

### Production Environment (Docker)
```
Docker Host
├─ MySQL Container (Port 3306)
│  └─ Persistent Volume
├─ Application Container (Port 3000)
│  └─ Upload Volume
└─ Docker Network
```

### Production Environment (Cloud)
```
Cloud Provider
├─ Load Balancer (HTTPS)
├─ Next.js App (Multiple instances)
├─ MySQL Database (Managed Service)
└─ S3/Scaleway (Object Storage)
```

## Future Enhancements

### Phase 2 Features
- Multi-language support (i18n)
- PWA offline capabilities
- Video transcoding pipeline
- Advanced analytics dashboard
- Bulk user import/export

### Phase 3 Features
- Mobile native apps (React Native)
- AI-powered quiz generation
- Video annotation and notes
- Live training sessions
- Integration APIs for HR systems

### Phase 4 Features
- Machine learning for personalized learning paths
- Predictive risk analysis
- Advanced reporting and BI tools
- Multi-tenancy improvements
- Microservices architecture (if needed)

## Code Organization

```
src/
├── app/                    # Next.js App Router
│   ├── (auth)/            # Auth-related pages (grouped route)
│   ├── dashboard/         # Protected dashboard area
│   ├── api/               # API routes
│   └── globals.css        # Global styles
├── components/            # Reusable components
│   ├── dashboard/         # Dashboard-specific
│   ├── ui/                # Generic UI components
│   └── forms/             # Form components
├── lib/                   # Utility libraries
│   ├── auth.ts            # Authentication config
│   ├── prisma.ts          # Database client
│   ├── storage.ts         # Storage service
│   └── utils.ts           # Helper functions
└── types/                 # TypeScript type definitions
```

## Best Practices Implemented

### Code Quality
- TypeScript for type safety
- ESLint for code linting
- Consistent naming conventions
- Modular component structure
- Separation of concerns

### Performance
- Server Components by default
- Minimal client-side JavaScript
- Efficient database queries
- Optimized images and assets
- Lazy loading strategies

### Security
- Environment variable management
- Secure authentication flow
- Input validation and sanitization
- SQL injection prevention
- XSS protection

### Maintainability
- Clear folder structure
- Documented code
- Reusable components
- Consistent styling approach
- Version control best practices

---

This architecture is designed to be robust, scalable, and maintainable while providing an excellent user experience for industrial safety training.
