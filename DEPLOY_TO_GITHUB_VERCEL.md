# 🚀 Deploy to GitHub & Vercel - Step by Step Guide

## ⚡ Quick Deployment Steps

### Step 1: Initialize Git and Push to GitHub

Open your terminal in the project directory and run:

```bash
# Initialize git repository
git init

# Add all files
git add .

# Create initial commit
git commit -m "Initial commit: Complete Healthy Smile Rome dental clinic application"

# Create repository on GitHub first, then:
# Replace YOUR_USERNAME with your GitHub username
git remote add origin https://github.com/YOUR_USERNAME/healthy-smile-rome.git

# Push to GitHub
git branch -M main
git push -u origin main
```

**Or use SSH:**
```bash
git remote add origin git@github.com:YOUR_USERNAME/healthy-smile-rome.git
git branch -M main
git push -u origin main
```

### Step 2: Deploy Frontend to Vercel

#### Option A: Via Vercel Dashboard (Easiest)

1. **Go to**: https://vercel.com
2. **Sign up/Login** with your GitHub account
3. **Click**: "Add New..." → "Project"
4. **Import** your `healthy-smile-rome` repository
5. **Configure**:
   - Framework Preset: **Vite** (auto-detected)
   - Root Directory: `./` (leave default)
   - Build Command: `npm run build` (auto-detected)
   - Output Directory: `dist` (auto-detected)
6. **Add Environment Variable**:
   - Click "Environment Variables"
   - Name: `VITE_API_URL`
   - Value: `http://localhost:3001` (temporary, update after backend deploy)
   - Environments: Production, Preview, Development
7. **Click**: "Deploy"
8. **Wait** for deployment (2-3 minutes)
9. **Your site is live!** Copy the URL (e.g., `https://healthy-smile-rome.vercel.app`)

#### Option B: Via Vercel CLI

```bash
# Install Vercel CLI globally
npm install -g vercel

# Login to Vercel
vercel login

# Deploy (from project root)
vercel

# Follow prompts, then deploy to production
vercel --prod
```

### Step 3: Deploy Backend (Railway - Free Tier Available)

1. **Go to**: https://railway.app
2. **Sign up** with GitHub
3. **Create New Project** → "Deploy from GitHub repo"
4. **Select** your `healthy-smile-rome` repository
5. **Configure**:
   - **Root Directory**: `backend`
   - Click on the service → Settings
6. **Add PostgreSQL Database**:
   - Click "+ New" → "Database" → "PostgreSQL"
   - Railway automatically sets `DATABASE_URL`
7. **Add Environment Variables**:
   - Go to Variables tab
   - Add these variables:
     ```
     PORT=3001
     NODE_ENV=production
     FRONTEND_URL=https://your-vercel-app.vercel.app
     JWT_SECRET=change-this-to-a-random-32-char-string
     ADMIN_PASSWORD_HASH=$2a$10$rN8XKvVvZvVvZvVvZvVvZu
     ```
   - Note: `DATABASE_URL` is auto-added by Railway
8. **Deploy**:
   - Railway auto-deploys on push
   - Wait for build to complete
   - Copy the deployment URL (e.g., `https://healthy-smile-backend-production.up.railway.app`)
9. **Run Database Migrations**:
   - In Railway, go to your service
   - Click "Deploy Logs" or "Shell"
   - Run: `npx prisma migrate deploy`
   - Or install Railway CLI and run locally:
     ```bash
     railway login
     railway link
     railway run npx prisma migrate deploy
     ```
10. **Update Frontend Environment Variable**:
    - Go back to Vercel Dashboard
    - Your Project → Settings → Environment Variables
    - Update `VITE_API_URL` to your Railway backend URL
    - Redeploy frontend (or it will auto-redeploy)

### Step 4: Initialize Database with Default Data

After backend is deployed and migrations are run:

1. **Visit**: `https://your-vercel-app.vercel.app/#/admin`
2. **Login**:
   - Email: `admin@example.com` (any email works)
   - Password: `admin123`
3. **The admin dashboard should load**
4. (Optional) Initialize services by calling the init endpoint or manually add services

---

## 🔄 Complete Command Sequence (Copy-Paste)

Run these commands in order:

```bash
# 1. Initialize Git
git init

# 2. Add all files
git add .

# 3. Create initial commit
git commit -m "Initial commit: Complete Healthy Smile Rome application"

# 4. Create repository on GitHub first, then add remote
# (Replace YOUR_USERNAME with your actual GitHub username)
git remote add origin https://github.com/YOUR_USERNAME/healthy-smile-rome.git

# 5. Push to GitHub
git branch -M main
git push -u origin main

# 6. Deploy to Vercel (if using CLI)
npm install -g vercel
vercel login
vercel --prod
```

---

## 📝 Important Notes

### Before Pushing to GitHub:

1. **Check `.gitignore`** - Make sure sensitive files are ignored:
   - `.env` files
   - `node_modules/`
   - `dist/`
   - Database files

2. **Update Environment Variables**:
   - Frontend `.env.example` is safe to commit
   - Backend `.env` should NOT be committed
   - Use Vercel/Railway environment variables instead

### After Deployment:

1. **Update Backend `FRONTEND_URL`** to your Vercel URL
2. **Update Frontend `VITE_API_URL`** to your Railway backend URL
3. **Change default admin password** in production
4. **Test the complete flow**:
   - Book an appointment
   - Check admin dashboard
   - Verify email notifications (if configured)

---

## 🐛 Troubleshooting

### Git Push Issues:
```bash
# If remote already exists
git remote remove origin
git remote add origin https://github.com/YOUR_USERNAME/healthy-smile-rome.git

# Force push (use carefully)
git push -u origin main --force
```

### Vercel Build Fails:
- Check build logs in Vercel dashboard
- Ensure `package.json` has all dependencies
- Verify `VITE_API_URL` is set

### Railway Deployment Issues:
- Check deployment logs in Railway dashboard
- Ensure `DATABASE_URL` is set
- Verify all environment variables are correct
- Check Prisma migrations ran successfully

### Backend Not Connecting:
- Verify CORS is configured correctly
- Check `FRONTEND_URL` in backend matches Vercel URL
- Ensure backend is deployed and running
- Check Railway deployment logs for errors

---

## ✅ Post-Deployment Checklist

- [ ] Frontend deployed on Vercel
- [ ] Backend deployed on Railway
- [ ] Database migrations completed
- [ ] Environment variables configured (both frontend and backend)
- [ ] CORS configured correctly
- [ ] Test booking flow
- [ ] Test admin dashboard login
- [ ] Verify email notifications (if SMTP configured)
- [ ] Check mobile responsiveness
- [ ] Test multi-language switching
- [ ] Monitor error logs

---

## 🎉 You're Done!

Your application should now be live at:
- **Frontend**: `https://your-project.vercel.app`
- **Backend**: `https://your-backend.railway.app`

Share your Vercel URL with clients and start accepting bookings! 🦷✨

---

## 📞 Support

If you encounter issues:
1. Check deployment logs in Vercel/Railway dashboards
2. Review error messages carefully
3. Verify all environment variables are set
4. Ensure database migrations ran successfully

**Happy Deploying!** 🚀

