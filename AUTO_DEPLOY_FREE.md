# 🆓 100% FREE Automated Deployment Guide

This guide uses **completely FREE** hosting services with maximum automation.

## 🎯 Free Services Used

- ✅ **Frontend**: Vercel (FREE forever)
- ✅ **Backend**: Railway (FREE tier) or Render (FREE tier)
- ✅ **Database**: Included with Railway/Render (FREE)

---

## ⚡ Quick Start - Automated Deployment

### Option 1: Automated Script (Windows PowerShell)

Just run this one command:

```powershell
.\deploy-free.ps1
```

The script will:
1. ✅ Check and install Vercel CLI
2. ✅ Help you push to GitHub
3. ✅ Deploy to Vercel automatically
4. ✅ Guide you through backend setup

### Option 2: Manual Steps (5 minutes)

#### Step 1: Push to GitHub (2 minutes)

```bash
# 1. Create repository on GitHub
# Go to: https://github.com/new
# Name: healthy-smile-rome
# DON'T check "Initialize with README"

# 2. Push code
git remote add origin https://github.com/YOUR_USERNAME/healthy-smile-rome.git
git branch -M main
git push -u origin main
```

#### Step 2: Deploy Frontend to Vercel (1 minute)

**Via Website (Easiest):**
1. Go to: https://vercel.com/signup
2. Sign up with GitHub (FREE)
3. Click "Add New..." → "Project"
4. Import `healthy-smile-rome`
5. Click "Deploy" (all settings auto-detected!)
6. ✅ Done! Your site is live!

**Or via CLI:**
```bash
npm install -g vercel
vercel login
vercel --prod
```

#### Step 3: Deploy Backend to Railway (2 minutes)

1. **Go to**: https://railway.app/new
2. **Sign up** with GitHub (FREE)
3. **Click**: "Deploy from GitHub repo"
4. **Select**: `healthy-smile-rome`
5. **Settings** → **Root Directory**: `backend`
6. **Add Database**:
   - Click "+ New"
   - Select "Database" → "PostgreSQL" (FREE tier)
7. **Add Environment Variables** (Variables tab):
   ```
   PORT=3001
   NODE_ENV=production
   FRONTEND_URL=https://your-vercel-app.vercel.app
   JWT_SECRET=change-this-to-random-32-chars
   ADMIN_PASSWORD_HASH=$2a$10$rN8XKvVvZvVvZvVvZvVvZu
   ```
   (DATABASE_URL is auto-added by Railway)
8. **Deploy**: Railway auto-deploys!
9. **Copy backend URL**: Click on service → Settings → Generate Domain

#### Step 4: Connect Frontend to Backend (1 minute)

1. Go back to **Vercel Dashboard**
2. Your Project → **Settings** → **Environment Variables**
3. Add/Update:
   - Name: `VITE_API_URL`
   - Value: Your Railway backend URL
   - Environments: All
4. Click **Save**
5. Go to **Deployments** → Click **"..."** → **Redeploy**

---

## 🎉 You're Done!

Your app is now live for FREE:

- **Frontend**: `https://your-project.vercel.app` (FREE forever)
- **Backend**: `https://your-backend.railway.app` (FREE tier)
- **Admin**: `https://your-project.vercel.app/#/admin`

---

## 🔧 Initialize Database

After backend is deployed:

1. **Install Railway CLI** (optional):
```bash
npm install -g @railway/cli
```

2. **Run migrations**:
```bash
railway login
railway link
railway run npx prisma migrate deploy
```

**Or use Railway Dashboard:**
- Go to your service → Click "Shell"
- Run: `npx prisma migrate deploy`

---

## 📋 Free Tier Limits

### Vercel (Frontend)
- ✅ Unlimited deployments
- ✅ Free SSL
- ✅ Global CDN
- ✅ 100GB bandwidth/month
- ✅ Custom domains

### Railway (Backend)
- ✅ $5 free credit/month (enough for small apps)
- ✅ Auto-scaling
- ✅ Free PostgreSQL
- ✅ Custom domains

### Alternative: Render (Also FREE)
- ✅ 750 hours/month free
- ✅ Free PostgreSQL
- ✅ Auto-deploy from GitHub

---

## 🐛 Troubleshooting

### Vercel Build Fails
- Check build logs in dashboard
- Ensure all files are pushed to GitHub

### Railway Deployment Issues
- Check deployment logs
- Verify environment variables
- Ensure PostgreSQL is added

### Backend Not Connecting
- Update `VITE_API_URL` in Vercel
- Check CORS settings
- Verify `FRONTEND_URL` in Railway matches Vercel URL

---

## ✅ Checklist

- [ ] Code pushed to GitHub
- [ ] Frontend deployed on Vercel (FREE)
- [ ] Backend deployed on Railway (FREE)
- [ ] Database created (FREE)
- [ ] Environment variables configured
- [ ] Migrations run
- [ ] Frontend connected to backend
- [ ] Test booking flow
- [ ] Test admin panel (password: `admin123`)

---

## 🆘 Need Help?

Everything is configured for free deployment. Just follow the steps above!

**Total Cost: $0.00** 🎉

