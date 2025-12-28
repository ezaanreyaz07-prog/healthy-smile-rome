# System Architecture - Healthy Smile in Rome

## Overview

This document describes the architecture of the Healthy Smile in Rome dental clinic web application.

---

## Architecture Diagram

```
┌─────────────────────────────────────────────────────────────┐
│                        CLIENT BROWSER                        │
│  ┌──────────────────────────────────────────────────────┐   │
│  │              React Frontend (Vite)                    │   │
│  │  - Home, Services, Booking, About, Contact, FAQ      │   │
│  │  - Multi-language (IT/EN)                            │   │
│  │  - Responsive Design (Tailwind CSS)                  │   │
│  └─────────────────┬────────────────────────────────────┘   │
└────────────────────┼─────────────────────────────────────────┘
                     │ HTTP/REST API
┌────────────────────┼─────────────────────────────────────────┐
│                    │                                          │
│  ┌─────────────────▼──────────────────────────────────────┐  │
│  │          Express.js Backend API (Node.js)              │  │
│  │  ┌────────────────────────────────────────────────┐    │  │
│  │  │  Authentication (JWT)                          │    │  │
│  │  │  Appointment Booking Logic                     │    │  │
│  │  │  Email Service (Nodemailer)                    │    │  │
│  │  │  Business Rules & Validation                   │    │  │
│  │  └────────────────────────────────────────────────┘    │  │
│  └─────────────────┬──────────────────────────────────────┘  │
│                    │                                          │
└────────────────────┼─────────────────────────────────────────┘
                     │ Prisma ORM
┌────────────────────┼─────────────────────────────────────────┐
│                    │                                          │
│  ┌─────────────────▼──────────────────────────────────────┐  │
│  │              PostgreSQL Database                        │  │
│  │  ┌──────────────────────────────────────────────────┐  │  │
│  │  │  - Users (Admin/Staff/Patients)                  │  │  │
│  │  │  - Appointments                                  │  │  │
│  │  │  - Services + Translations (IT/EN)               │  │  │
│  │  │  - Business Hours & Holidays                     │  │  │
│  │  │  - Contact Messages                              │  │  │
│  │  └──────────────────────────────────────────────────┘  │  │
│  └──────────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────────┘

         ┌──────────────────────────────────────┐
         │   External Services                  │
         │  - Email (SMTP/SendGrid)             │
         │  - SMS (Optional - Twilio)           │
         └──────────────────────────────────────┘
```

---

## Technology Stack

### Frontend
- **Framework**: React 19 with TypeScript
- **Build Tool**: Vite
- **Styling**: Tailwind CSS
- **Routing**: Hash-based routing (client-side)
- **Icons**: Lucide React
- **Language**: TypeScript

### Backend
- **Runtime**: Node.js 18+
- **Framework**: Express.js 5
- **ORM**: Prisma
- **Database**: PostgreSQL 14+
- **Authentication**: JWT (JSON Web Tokens)
- **Email**: Nodemailer
- **Language**: TypeScript

### Infrastructure
- **Containerization**: Docker & Docker Compose
- **Process Manager**: PM2 (production)
- **Web Server**: Nginx (production frontend)
- **Deployment**: Vercel (frontend), Railway/Heroku (backend)

---

## Data Flow

### Appointment Booking Flow

```
1. User selects service → Frontend
2. User selects date/time → Frontend
3. User fills personal info → Frontend
4. Frontend sends POST /api/appointments → Backend
5. Backend validates:
   - Time slot available?
   - Business hours check
   - Holiday check
6. Backend creates appointment → Database
7. Backend sends confirmation email → Email Service
8. Backend returns success → Frontend
9. Frontend shows confirmation → User
```

### Admin Dashboard Flow

```
1. Admin logs in → POST /api/auth/login
2. Backend validates credentials
3. Backend returns JWT token
4. Frontend stores token
5. Admin requests appointments → GET /api/admin/appointments
6. Backend validates JWT → Middleware
7. Backend queries database → Prisma
8. Backend returns appointments → Frontend
9. Admin can update/delete → PATCH/DELETE /api/admin/appointments/:id
```

---

## Database Schema

### Key Tables

**Users**
- Admin/Staff authentication
- Optional patient accounts

**Services**
- Treatment types
- Linked with ServiceTranslation for i18n

**ServiceTranslation**
- Italian and English content for each service

**Appointments**
- Patient information
- Date/time
- Service reference
- Status (PENDING, CONFIRMED, CANCELLED, etc.)

**BusinessHour**
- Weekly schedule configuration

**Holiday**
- Closure dates

**ContactMessage**
- Contact form submissions

---

## Security

### Authentication
- JWT tokens for admin access
- Password hashing with bcryptjs
- Token expiration (24 hours)

### CORS
- Configured for specific frontend origin
- Credentials enabled

### Input Validation
- Required fields checked
- Email format validation
- Date/time validation

### SQL Injection Prevention
- Prisma ORM parameterized queries
- No raw SQL queries

---

## Multi-Language Support

### Implementation
- Frontend: Translation objects in `constants.ts`
- Backend: ServiceTranslation table
- URL-based language switching
- SEO: Alternate language links in meta tags

### Content Management
- Static translations: Frontend constants
- Dynamic content: Database translations
- Language detection: URL parameter or localStorage

---

## API Endpoints

### Public
- `GET /api/services` - List all services
- `GET /api/appointments/available` - Get available time slots
- `POST /api/appointments` - Create appointment
- `POST /api/contact` - Submit contact form
- `GET /api/health` - Health check

### Admin (Protected)
- `POST /api/auth/login` - Admin login
- `GET /api/admin/appointments` - List appointments
- `PATCH /api/admin/appointments/:id` - Update appointment
- `DELETE /api/admin/appointments/:id` - Delete appointment
- `GET /api/admin/stats` - Dashboard statistics
- `POST /api/admin/init` - Initialize default data

---

## Deployment Architecture

### Development
```
Frontend (Vite Dev Server) :3000
Backend (Express)          :3001
PostgreSQL (Local)         :5432
```

### Production (Option 1: Cloud)
```
Frontend: Vercel/Netlify
Backend: Railway/Heroku
Database: Managed PostgreSQL
CDN: Automatic (Vercel)
```

### Production (Option 2: VPS)
```
Frontend: Nginx (static files)
Backend: PM2 + Express
Database: PostgreSQL (same server)
SSL: Let's Encrypt
```

---

## Scalability Considerations

### Current Setup
- Single server deployment
- Suitable for small to medium traffic

### Future Improvements
- Database connection pooling
- Redis for caching
- CDN for static assets
- Load balancing (multiple backend instances)
- Database replication
- Email queue system (Bull/BullMQ)

---

## Monitoring & Logging

### Recommended Tools
- **Error Tracking**: Sentry
- **Analytics**: Google Analytics / Plausible
- **Uptime**: UptimeRobot / Pingdom
- **Logs**: PM2 logs / CloudWatch / LogTail

---

## Backup Strategy

### Database
- Daily automated backups
- Retention: 30 days
- Restore testing: Monthly

### Code
- Git repository (GitHub/GitLab)
- Tagged releases
- Deployment rollback capability

---

## Performance Optimization

### Frontend
- Code splitting (Vite automatic)
- Image optimization
- Lazy loading
- Gzip compression (Nginx)

### Backend
- Database indexes on frequently queried fields
- Connection pooling (Prisma)
- Response caching (future enhancement)

---

## Development Workflow

1. **Feature Development**
   - Create feature branch
   - Develop frontend + backend
   - Test locally
   - Submit PR

2. **Testing**
   - Manual testing
   - Integration testing (future: automated tests)

3. **Deployment**
   - Merge to main
   - Auto-deploy triggers
   - Database migrations run automatically

---

## Future Enhancements

### Phase 2
- Patient portal (account creation)
- Online payment integration (Stripe)
- SMS notifications (Twilio)
- Calendar integration (Google Calendar)
- Advanced analytics dashboard

### Phase 3
- Mobile app (React Native)
- Telemedicine integration
- AI chatbot for FAQ
- Review system integration

---

**Last Updated**: January 2024

