# Free Deployment Script for Healthy Smile Rome
# This script automates as much as possible

Write-Host "🚀 Setting up FREE deployment for Healthy Smile Rome..." -ForegroundColor Green
Write-Host ""

# Check if Vercel CLI is installed
$vercelInstalled = Get-Command vercel -ErrorAction SilentlyContinue

if (-not $vercelInstalled) {
    Write-Host "📦 Installing Vercel CLI..." -ForegroundColor Yellow
    npm install -g vercel
} else {
    Write-Host "✅ Vercel CLI already installed" -ForegroundColor Green
}

Write-Host ""
Write-Host "📝 STEP 1: Push to GitHub" -ForegroundColor Cyan
Write-Host "   I'll help you push to GitHub..." -ForegroundColor Gray
Write-Host ""

# Check if remote exists
$remoteExists = git remote get-url origin -ErrorAction SilentlyContinue

if (-not $remoteExists) {
    Write-Host "⚠️  GitHub remote not configured." -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Please:" -ForegroundColor White
    Write-Host "1. Go to: https://github.com/new" -ForegroundColor White
    Write-Host "2. Create repository: healthy-smile-rome" -ForegroundColor White
    Write-Host "3. DO NOT initialize with README" -ForegroundColor White
    Write-Host "4. Copy the repository URL" -ForegroundColor White
    Write-Host ""
    $repoUrl = Read-Host "Paste your GitHub repository URL here (or press Enter to skip)"
    
    if ($repoUrl) {
        git remote add origin $repoUrl
        git branch -M main
        Write-Host "✅ Remote added! Pushing to GitHub..." -ForegroundColor Green
        git push -u origin main
    } else {
        Write-Host "⏭️  Skipped. Run these commands later:" -ForegroundColor Yellow
        Write-Host "   git remote add origin YOUR_GITHUB_URL" -ForegroundColor Gray
        Write-Host "   git branch -M main" -ForegroundColor Gray
        Write-Host "   git push -u origin main" -ForegroundColor Gray
    }
} else {
    Write-Host "✅ GitHub remote already configured: $remoteExists" -ForegroundColor Green
    Write-Host "Pushing to GitHub..." -ForegroundColor Yellow
    git push -u origin main
}

Write-Host ""
Write-Host "📝 STEP 2: Deploy Frontend to Vercel (FREE)" -ForegroundColor Cyan
Write-Host ""
Write-Host "Vercel will open in your browser for authentication..." -ForegroundColor Yellow
Write-Host "After logging in, it will deploy automatically!" -ForegroundColor Yellow
Write-Host ""

# Check if already logged in to Vercel
Write-Host "Checking Vercel authentication..." -ForegroundColor Yellow
$vercelLoggedIn = vercel whoami 2>&1 | Select-String -Pattern "@" -Quiet

if (-not $vercelLoggedIn) {
    Write-Host "🔐 Login to Vercel (browser will open)..." -ForegroundColor Yellow
    vercel login
} else {
    Write-Host "✅ Already logged in to Vercel" -ForegroundColor Green
}

Write-Host ""
Write-Host "🚀 Deploying to Vercel..." -ForegroundColor Green
Write-Host ""

# Create .vercelignore if not exists
if (-not (Test-Path ".vercelignore")) {
    @"
node_modules
backend
.env
.env.local
"@ | Out-File -FilePath ".vercelignore" -Encoding utf8
}

# Deploy to Vercel
vercel --prod --yes

Write-Host ""
Write-Host "✅ Deployment started!" -ForegroundColor Green
Write-Host ""
Write-Host "📝 STEP 3: Deploy Backend (Next Steps)" -ForegroundColor Cyan
Write-Host ""
Write-Host "For backend, use Railway (FREE tier available):" -ForegroundColor Yellow
Write-Host "1. Go to: https://railway.app" -ForegroundColor White
Write-Host "2. Sign up with GitHub (FREE)" -ForegroundColor White
Write-Host "3. New Project → Deploy from GitHub" -ForegroundColor White
Write-Host "4. Select: healthy-smile-rome" -ForegroundColor White
Write-Host "5. Root Directory: backend" -ForegroundColor White
Write-Host "6. Add PostgreSQL database (FREE)" -ForegroundColor White
Write-Host "7. See DEPLOY_TO_GITHUB_VERCEL.md for environment variables" -ForegroundColor White
Write-Host ""
Write-Host "🎉 Your frontend is deploying to Vercel (FREE)!" -ForegroundColor Green
Write-Host ""

