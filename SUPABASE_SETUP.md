# 🆓 Supabase Setup Guide - FREE Backend

Supabase is a FREE Firebase alternative with PostgreSQL database. Perfect for your dental clinic app!

---

## ✅ Why Supabase?

- ✅ **100% FREE tier** (no credit card required)
- ✅ **PostgreSQL database** (same as before!)
- ✅ **Built-in authentication**
- ✅ **Auto-generated REST APIs**
- ✅ **Easy to set up** (5 minutes)
- ✅ **No backend server needed** (direct from frontend)
- ✅ **Real-time capabilities**
- ✅ **Production ready**

---

## 🚀 Setup Steps (5 Minutes)

### Step 1: Create Supabase Account (FREE)

1. Go to: **https://supabase.com**
2. Click **"Start your project"**
3. Sign up with GitHub (FREE)
4. Click **"New Project"**
5. Fill in:
   - **Name**: `healthy-smile-rome`
   - **Database Password**: (create a strong password, save it!)
   - **Region**: Choose closest to you
   - **Pricing Plan**: **FREE**
6. Click **"Create new project"**
7. Wait 2 minutes for setup

### Step 2: Get Your API Keys

1. In your Supabase project, click **"Settings"** (gear icon)
2. Click **"API"**
3. Copy these two values:
   - **Project URL** (looks like: `https://xxxxx.supabase.co`)
   - **anon public key** (long string)

**Save these - you'll need them!**

### Step 3: Set Up Database

1. In Supabase dashboard, click **"SQL Editor"** (left sidebar)
2. Click **"New query"**
3. Copy and paste the entire contents of `supabase-setup.sql`
4. Click **"Run"** (or press Ctrl+Enter)
5. You should see "Success. No rows returned"

### Step 4: Create Admin User

1. In Supabase dashboard, click **"Authentication"** (left sidebar)
2. Click **"Users"**
3. Click **"Add user"** → **"Create new user"**
4. Fill in:
   - **Email**: `admin@healthysmileinrome.com` (or your email)
   - **Password**: `admin123` (change later!)
   - **Auto Confirm User**: ✅ Check this
5. Click **"Create user"**

### Step 5: Add Environment Variables to Vercel

1. Go to your **Vercel dashboard**
2. Select your project: `healthy-smile-rome`
3. Go to **"Settings"** → **"Environment Variables"**
4. Add these **3 variables**:

   **Variable 1:**
   - Name: `VITE_SUPABASE_URL`
   - Value: Your Project URL (from Step 2)
   - Environments: Production, Preview, Development

   **Variable 2:**
   - Name: `VITE_SUPABASE_ANON_KEY`
   - Value: Your anon public key (from Step 2)
   - Environments: Production, Preview, Development

   **Variable 3:**
   - Name: `VITE_API_URL`
   - Value: `https://your-project.supabase.co` (same as SUPABASE_URL, optional - we don't need it now)
   - Environments: Production, Preview, Development

5. Click **"Save"**

### Step 6: Update Frontend Code

The code is already updated! Just redeploy:

1. In Vercel, go to **"Deployments"**
2. Click **"..."** on latest deployment
3. Click **"Redeploy"**

---

## 🎉 Done!

Your app now uses Supabase as the backend:
- ✅ Database: Supabase PostgreSQL (FREE)
- ✅ Authentication: Supabase Auth (FREE)
- ✅ No backend server needed!
- ✅ Everything works directly from frontend

---

## 📋 Free Tier Limits

**Supabase FREE tier includes:**
- 500 MB database
- 2 GB bandwidth/month
- 50,000 monthly active users
- Unlimited API requests
- Real-time subscriptions
- Email authentication

**Perfect for your dental clinic!** 🎯

---

## 🔐 Admin Login

After setup:
- **Email**: The email you created in Step 4
- **Password**: `admin123` (change it in Supabase Auth!)

---

## 🆘 Troubleshooting

### "Invalid API key"
- Check environment variables in Vercel
- Make sure you copied the full keys
- Redeploy after adding variables

### "Table doesn't exist"
- Run the SQL setup script again
- Check SQL Editor for errors

### "Not authenticated"
- Create admin user in Authentication tab
- Use the email/password you created

---

## 📚 Next Steps

1. ✅ Set up Supabase account
2. ✅ Run SQL setup
3. ✅ Create admin user
4. ✅ Add environment variables to Vercel
5. ✅ Redeploy Vercel
6. ✅ Test your app!

---

**That's it! Your app now has a FREE, production-ready backend! 🚀**

