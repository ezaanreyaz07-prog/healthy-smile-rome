# ⚡ QUICK DEPLOY GUIDE - GitHub & Vercel

## 🎯 What You Need

1. GitHub account (free): https://github.com/signup
2. Vercel account (free): https://vercel.com/signup
3. Railway account (free): https://railway.app (for backend)

---

## 📝 Step-by-Step Commands

### 1️⃣ Configure Git (First Time Only)

```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

### 2️⃣ Push to GitHub

```bash
# All files are already added and ready
git commit -m "Initial commit: Complete Healthy Smile Rome application"

# Create repository on GitHub first (see below), then:
git remote add origin https://github.com/YOUR_USERNAME/healthy-smile-rome.git
git branch -M main
git push -u origin main
```

**To create GitHub repository:**
1. Go to: https://github.com/new
2. Repository name: `healthy-smile-rome`
3. Description: "Dental clinic web application"
4. **Don't** check "Initialize with README"
5. Click "Create repository"
6. Copy the repository URL and use it in the command above

### 3️⃣ Deploy to Vercel (Frontend)

**Option A - Via Website (Easiest):**
1. Go to: https://vercel.com
2. Sign up/Login with GitHub
3. Click "Add New..." → "Project"
4. Import your `healthy-smile-rome` repository
5. Configure:
   - Framework: **Vite** (auto-detected)
   - Environment Variable:
     - Name: `VITE_API_URL`
     - Value: `http://localhost:3001` (update later after backend deploy)
   - Click "Deploy"
6. Copy your live URL!

**Option B - Via CLI:**
```bash
npm install -g vercel
vercel login
vercel --prod
```

### 4️⃣ Deploy Backend to Railway

1. Go to: https://railway.app
2. Sign up with GitHub
3. "New Project" → "Deploy from GitHub repo"
4. Select `healthy-smile-rome`
5. Settings → Root Directory: `backend`
6. Add PostgreSQL: "+ New" → "Database" → "PostgreSQL"
7. Add Environment Variables (Variables tab):
   ```
   PORT=3001
   NODE_ENV=production
   FRONTEND_URL=https://your-vercel-app.vercel.app
   JWT_SECRET=your-random-secret-key-min-32-chars
   ADMIN_PASSWORD_HASH=$2a$10$rN8XKvVvZvVvZvVvZvVvZu
   ```
8. Copy Railway backend URL (e.g., `https://xxx.up.railway.app`)
9. Update Vercel environment variable `VITE_API_URL` to Railway URL
10. Redeploy Vercel

### 5️⃣ Initialize Database

```bash
# Install Railway CLI (optional)
npm install -g @railway/cli

# Or use Railway dashboard shell
railway login
railway link
railway run npx prisma migrate deploy
```

---

## ✅ Quick Checklist

- [ ] Git configured (`git config --global user.name` and `user.email`)
- [ ] GitHub repository created
- [ ] Code pushed to GitHub
- [ ] Vercel project created and deployed
- [ ] Railway project created and deployed
- [ ] Environment variables set (both Vercel and Railway)
- [ ] Database migrations run
- [ ] Frontend URL updated in backend `FRONTEND_URL`
- [ ] Backend URL updated in frontend `VITE_API_URL`
- [ ] Test booking flow
- [ ] Test admin login (password: `admin123`)

---

## 🔗 Your Live URLs

After deployment, you'll have:

- **Frontend**: `https://your-project.vercel.app`
- **Backend**: `https://your-backend.railway.app`
- **Admin**: `https://your-project.vercel.app/#/admin`

---

## 🆘 Need Help?

See detailed guide: `DEPLOY_TO_GITHUB_VERCEL.md`

---

**That's it! Your app is live! 🎉**

