# Interactive Deployment Setup Script
# This script helps you prepare and deploy your application

Write-Host ""
Write-Host "╔════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║  Employee Management POC - Deployment Assistant     ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# Check if git is initialized
if (-not (Test-Path .git)) {
    Write-Host "⚠️  Git not initialized. Initializing now..." -ForegroundColor Yellow
    git init
    Write-Host "✅ Git initialized" -ForegroundColor Green
}

# Check if code is committed
$hasUncommitted = git diff --quiet 2>$null
if (-not $hasUncommitted) {
    Write-Host "⚠️  You have uncommitted changes." -ForegroundColor Yellow
    $commit = Read-Host "Would you like to commit now? (y/n)"
    if ($commit -eq "y") {
        $message = Read-Host "Enter commit message (or press Enter for default)"
        if ([string]::IsNullOrWhiteSpace($message)) {
            $message = "Ready for deployment"
        }
        git add .
        git commit -m $message
        Write-Host "✅ Changes committed" -ForegroundColor Green
    }
}

# Check if remote is set
$remote = git remote get-url origin 2>$null
if (-not $remote) {
    Write-Host ""
    Write-Host "📦 GitHub Repository Setup" -ForegroundColor Yellow
    Write-Host "===========================" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "You need to create a GitHub repository first:" -ForegroundColor White
    Write-Host "1. Go to https://github.com/new" -ForegroundColor Cyan
    Write-Host "2. Create a new repository" -ForegroundColor Cyan
    Write-Host "3. Copy the repository URL" -ForegroundColor Cyan
    Write-Host ""
    $repoUrl = Read-Host "Enter your GitHub repository URL (or press Enter to skip)"
    if ($repoUrl) {
        git remote add origin $repoUrl
        Write-Host "✅ Remote added" -ForegroundColor Green
        $push = Read-Host "Would you like to push now? (y/n)"
        if ($push -eq "y") {
            git branch -M main
            git push -u origin main
            Write-Host "✅ Code pushed to GitHub" -ForegroundColor Green
        }
    }
} else {
    Write-Host "✅ Git remote configured: $remote" -ForegroundColor Green
}

Write-Host ""
Write-Host "🚀 Deployment Options" -ForegroundColor Cyan
Write-Host "=====================" -ForegroundColor Cyan
Write-Host ""
Write-Host "1. Backend (Railway) - Deploy GraphQL API" -ForegroundColor White
Write-Host "2. Frontend (Vercel) - Deploy React App" -ForegroundColor White
Write-Host "3. Both - Full stack deployment" -ForegroundColor White
Write-Host "4. Generate JWT Secret" -ForegroundColor White
Write-Host "5. View deployment checklist" -ForegroundColor White
Write-Host ""

$choice = Read-Host "Select an option [1-5]"

switch ($choice) {
    "1" {
        Write-Host ""
        Write-Host "📦 Backend Deployment (Railway)" -ForegroundColor Yellow
        Write-Host "==============================" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "Step 1: Go to https://railway.app" -ForegroundColor Cyan
        Write-Host "Step 2: Sign up with GitHub" -ForegroundColor Cyan
        Write-Host "Step 3: New Project → Deploy from GitHub repo" -ForegroundColor Cyan
        Write-Host "Step 4: Select your repository" -ForegroundColor Cyan
        Write-Host "Step 5: Set root directory to: backend" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "Environment Variables to add:" -ForegroundColor Yellow
        $jwtSecret = -join ((48..57) + (65..90) + (97..122) | Get-Random -Count 32 | ForEach-Object {[char]$_})
        Write-Host "  JWT_SECRET = $jwtSecret" -ForegroundColor Green
        Write-Host "  NODE_ENV = production" -ForegroundColor Green
        Write-Host "  DATABASE_URL = (Auto-created when you add PostgreSQL)" -ForegroundColor Green
        Write-Host ""
        Write-Host "Step 6: Add PostgreSQL database (New → Database → PostgreSQL)" -ForegroundColor Cyan
        Write-Host "Step 7: After deployment, run: npm run seed" -ForegroundColor Cyan
        Write-Host ""
        $backendUrl = Read-Host "Enter your backend URL (after deployment): "
        if ($backendUrl) {
            Write-Host ""
            Write-Host "✅ Save this for frontend deployment:" -ForegroundColor Green
            Write-Host "   VITE_GRAPHQL_URL = $backendUrl/graphql" -ForegroundColor Cyan
        }
    }
    "2" {
        Write-Host ""
        Write-Host "🎨 Frontend Deployment (Vercel)" -ForegroundColor Yellow
        Write-Host "===============================" -ForegroundColor Yellow
        Write-Host ""
        $backendUrl = Read-Host "Enter your backend GraphQL URL (e.g., https://your-app.railway.app/graphql): "
        Write-Host ""
        Write-Host "Step 1: Go to https://vercel.com" -ForegroundColor Cyan
        Write-Host "Step 2: Sign up with GitHub" -ForegroundColor Cyan
        Write-Host "Step 3: New Project → Import Git Repository" -ForegroundColor Cyan
        Write-Host "Step 4: Select your repository" -ForegroundColor Cyan
        Write-Host "Step 5: Set root directory to: frontend" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "Environment Variable to add:" -ForegroundColor Yellow
        Write-Host "  VITE_GRAPHQL_URL = $backendUrl" -ForegroundColor Green
        Write-Host ""
        Write-Host "Step 6: Click Deploy!" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "✅ Your app will be live in 1-2 minutes!" -ForegroundColor Green
    }
    "3" {
        Write-Host ""
        Write-Host "🌐 Full Stack Deployment" -ForegroundColor Yellow
        Write-Host "========================" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "We'll deploy backend first, then frontend." -ForegroundColor White
        Write-Host ""
        Write-Host "=== STEP 1: BACKEND ===" -ForegroundColor Cyan
        Write-Host "Follow the backend deployment steps above." -ForegroundColor White
        Write-Host ""
        Read-Host "Press Enter when backend is deployed..."
        $backendUrl = Read-Host "Enter your backend URL (e.g., https://your-app.railway.app): "
        $graphqlUrl = "$backendUrl/graphql"
        Write-Host ""
        Write-Host "=== STEP 2: FRONTEND ===" -ForegroundColor Cyan
        Write-Host "Follow the frontend deployment steps above." -ForegroundColor White
        Write-Host ""
        Write-Host "Use this for VITE_GRAPHQL_URL:" -ForegroundColor Yellow
        Write-Host "  $graphqlUrl" -ForegroundColor Green
        Write-Host ""
        Read-Host "Press Enter when frontend is deployed..."
        Write-Host ""
        Write-Host "🎉 Your full stack app is now live!" -ForegroundColor Green
    }
    "4" {
        $jwtSecret = -join ((48..57) + (65..90) + (97..122) | Get-Random -Count 32 | ForEach-Object {[char]$_})
        Write-Host ""
        Write-Host "🔐 Generated JWT Secret:" -ForegroundColor Yellow
        Write-Host $jwtSecret -ForegroundColor Green
        Write-Host ""
        Write-Host "Copy this and use it as JWT_SECRET in Railway" -ForegroundColor Cyan
    }
    "5" {
        Write-Host ""
        Write-Host "📋 Opening deployment checklist..." -ForegroundColor Cyan
        if (Test-Path "DEPLOYMENT_CHECKLIST.md") {
            Get-Content "DEPLOYMENT_CHECKLIST.md"
        } else {
            Write-Host "Checklist file not found. See QUICK_DEPLOY.md instead." -ForegroundColor Yellow
        }
    }
    default {
        Write-Host "Invalid option" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "✅ Setup complete!" -ForegroundColor Green
Write-Host ""



