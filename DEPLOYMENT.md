# Deployment Guide - Healthy Smile in Rome

Complete deployment instructions for the dental clinic web application.

## 📋 Table of Contents

1. [Prerequisites](#prerequisites)
2. [Local Development Setup](#local-development-setup)
3. [Docker Deployment](#docker-deployment)
4. [Production Deployment](#production-deployment)
5. [Environment Variables](#environment-variables)
6. [Database Setup](#database-setup)
7. [Troubleshooting](#troubleshooting)

---

## Prerequisites

- **Node.js** 18+ and npm
- **PostgreSQL** 14+ (or use Docker)
- **Git**
- **Docker & Docker Compose** (optional, for containerized deployment)

---

## Local Development Setup

### 1. Clone Repository

```bash
git clone <repository-url>
cd healthy-smile-rome
```

### 2. Install Frontend Dependencies

```bash
npm install
```

### 3. Setup Backend

```bash
cd backend
npm install
```

### 4. Configure Environment Variables

Create `backend/.env` file:

```bash
cp backend/.env.example backend/.env
```

Edit `backend/.env` with your settings:

```env
DATABASE_URL="postgresql://user:password@localhost:5432/healthysmile?schema=public"
PORT=3001
FRONTEND_URL=http://localhost:3000
JWT_SECRET=your-secret-key-here
ADMIN_PASSWORD_HASH=$2a$10$rN8XKvVvZvVvZvVvZvVvZu
```

### 5. Setup Database

```bash
# Start PostgreSQL (if not running)
# macOS with Homebrew:
brew services start postgresql

# Linux:
sudo systemctl start postgresql

# Or use Docker:
docker run -d --name postgres -p 5432:5432 -e POSTGRES_PASSWORD=password postgres:16

# Run migrations
cd backend
npx prisma migrate dev

# Generate Prisma Client
npx prisma generate

# Initialize default data (optional)
npm run prisma:seed  # If seed script exists
```

### 6. Start Development Servers

**Terminal 1 - Frontend:**
```bash
npm run dev
```

**Terminal 2 - Backend:**
```bash
npm run backend:dev
```

Frontend: http://localhost:3000  
Backend API: http://localhost:3001

### 7. Initialize Database with Default Data

Visit the admin panel and login with password `admin123`, then call the init endpoint or run:

```bash
curl -X POST http://localhost:3001/api/admin/init \
  -H "Authorization: Bearer YOUR_TOKEN"
```

---

## Docker Deployment

### Quick Start with Docker Compose

```bash
# Copy environment file
cp backend/.env.example .env

# Edit .env with your settings

# Start all services
docker-compose up -d

# View logs
docker-compose logs -f

# Stop services
docker-compose down

# Stop and remove volumes (database data)
docker-compose down -v
```

### Manual Docker Build

```bash
# Build backend
cd backend
docker build -t healthy-smile-backend .

# Run backend
docker run -p 3001:3001 \
  -e DATABASE_URL="postgresql://..." \
  healthy-smile-backend
```

---

## Production Deployment

### Option 1: Vercel (Frontend) + Railway/Heroku (Backend)

#### Frontend on Vercel

1. Push code to GitHub
2. Go to [Vercel](https://vercel.com)
3. Import your repository
4. Configure:
   - **Framework Preset**: Vite
   - **Build Command**: `npm run build`
   - **Output Directory**: `dist`
   - **Environment Variables**:
     - `VITE_API_URL`: Your backend URL (e.g., `https://api.healthysmileinrome.com`)

5. Deploy!

#### Backend on Railway

1. Go to [Railway](https://railway.app)
2. New Project → Deploy from GitHub
3. Select repository and `backend` folder
4. Add PostgreSQL service
5. Configure environment variables (see below)
6. Railway automatically deploys on push

#### Backend on Heroku

```bash
# Install Heroku CLI
heroku login

# Create app
heroku create healthy-smile-backend

# Add PostgreSQL
heroku addons:create heroku-postgresql:hobby-dev

# Set environment variables
heroku config:set JWT_SECRET=your-secret
heroku config:set FRONTEND_URL=https://healthysmileinrome.com

# Deploy
git subtree push --prefix backend heroku main

# Run migrations
heroku run npx prisma migrate deploy
```

### Option 2: VPS Deployment (DigitalOcean, AWS EC2, etc.)

#### Server Setup

```bash
# SSH into server
ssh user@your-server-ip

# Install Node.js
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt-get install -y nodejs

# Install PostgreSQL
sudo apt-get install postgresql postgresql-contrib

# Install PM2 (process manager)
sudo npm install -g pm2

# Clone repository
git clone <repository-url>
cd healthy-smile-rome
```

#### Backend Setup

```bash
cd backend
npm install --production

# Setup .env
nano .env

# Run migrations
npx prisma migrate deploy

# Build
npm run build

# Start with PM2
pm2 start dist/server.js --name healthy-smile-api
pm2 save
pm2 startup
```

#### Frontend Setup (with Nginx)

```bash
# Build frontend
cd ..
npm install
npm run build

# Install Nginx
sudo apt-get install nginx

# Copy nginx config
sudo cp nginx.conf /etc/nginx/sites-available/healthysmile
sudo ln -s /etc/nginx/sites-available/healthysmile /etc/nginx/sites-enabled/

# Copy built files
sudo cp -r dist/* /var/www/healthysmile/

# Test and reload
sudo nginx -t
sudo systemctl reload nginx
```

---

## Environment Variables

### Frontend (.env or Vite env vars)

```env
VITE_API_URL=http://localhost:3001
```

### Backend (backend/.env)

```env
# Database
DATABASE_URL=postgresql://user:password@host:5432/database

# Server
PORT=3001
NODE_ENV=production
FRONTEND_URL=https://healthysmileinrome.com

# Security
JWT_SECRET=your-super-secret-jwt-key-minimum-32-characters
ADMIN_PASSWORD_HASH=$2a$10$... # Generate with: node -e "console.log(require('bcryptjs').hashSync('password', 10))"

# Email (Optional - for real email sending)
EMAIL_SMTP_HOST=smtp.gmail.com
EMAIL_SMTP_PORT=587
EMAIL_SMTP_SECURE=false
EMAIL_USER=your-email@gmail.com
EMAIL_PASSWORD=your-app-password
EMAIL_FROM="Healthy Smile Rome" <info@healthysmileinrome.com>
CLINIC_EMAIL=info@healthysmileinrome.com
```

---

## Database Setup

### Manual PostgreSQL Setup

```sql
-- Create database
CREATE DATABASE healthysmile;

-- Create user (optional)
CREATE USER healthysmile_user WITH PASSWORD 'your_password';
GRANT ALL PRIVILEGES ON DATABASE healthysmile TO healthysmile_user;
```

### Run Migrations

```bash
cd backend

# Development (creates migration files)
npx prisma migrate dev

# Production (applies migrations)
npx prisma migrate deploy
```

### Seed Default Data

After first migration, initialize services:

```bash
# Login to admin panel and use init endpoint, or:
curl -X POST http://localhost:3001/api/admin/init \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

---

## Troubleshooting

### Database Connection Issues

```bash
# Check PostgreSQL is running
sudo systemctl status postgresql

# Test connection
psql -h localhost -U user -d healthysmile

# Reset database (dev only!)
npx prisma migrate reset
```

### Port Already in Use

```bash
# Find process using port 3001
lsof -i :3001

# Kill process
kill -9 PID
```

### Prisma Client Not Generated

```bash
cd backend
npx prisma generate
```

### CORS Errors

Ensure `FRONTEND_URL` in backend `.env` matches your frontend URL exactly.

---

## SSL/HTTPS Setup (Production)

### Using Let's Encrypt with Nginx

```bash
# Install Certbot
sudo apt-get install certbot python3-certbot-nginx

# Get certificate
sudo certbot --nginx -d healthysmileinrome.com -d www.healthysmileinrome.com

# Auto-renewal
sudo certbot renew --dry-run
```

---

## Monitoring & Logs

### PM2 Monitoring

```bash
pm2 status
pm2 logs healthy-smile-api
pm2 monit
```

### Nginx Logs

```bash
sudo tail -f /var/log/nginx/access.log
sudo tail -f /var/log/nginx/error.log
```

---

## Backup & Restore

### Database Backup

```bash
pg_dump healthysmile > backup_$(date +%Y%m%d).sql
```

### Database Restore

```bash
psql healthysmile < backup_20240101.sql
```

---

## Support

For issues or questions, contact: info@healthysmileinrome.com

---

**Last Updated**: January 2024

