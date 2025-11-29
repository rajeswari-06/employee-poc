# Employee Management POC - Deployment Script (PowerShell)
# This script helps automate the deployment process

Write-Host "🚀 Employee Management POC - Deployment Helper" -ForegroundColor Cyan
Write-Host "==============================================" -ForegroundColor Cyan
Write-Host ""

# Check if user wants to deploy backend or frontend
$choice = Read-Host "Deploy (1) Backend, (2) Frontend, or (3) Both? [1/2/3]"

switch ($choice) {
    "1" {
        Write-Host "📦 Backend Deployment Setup" -ForegroundColor Yellow
        Write-Host "============================" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "Step 1: Push your code to GitHub"
        Write-Host "  git add ."
        Write-Host "  git commit -m 'Ready for deployment'"
        Write-Host "  git push origin main"
        Write-Host ""
        Write-Host "Step 2: Go to https://railway.app"
        Write-Host "  - Sign up/login"
        Write-Host "  - Click 'New Project' → 'Deploy from GitHub repo'"
        Write-Host "  - Select your repository"
        Write-Host "  - Set root directory to: backend"
        Write-Host ""
        Write-Host "Step 3: Add Environment Variables in Railway:"
        Write-Host "  - DATABASE_URL: (Auto-created by Railway PostgreSQL)"
        $jwtSecret = -join ((48..57) + (65..90) + (97..122) | Get-Random -Count 32 | ForEach-Object {[char]$_})
        Write-Host "  - JWT_SECRET: $jwtSecret"
        Write-Host "  - NODE_ENV: production"
        Write-Host ""
        Write-Host "Step 4: After deployment, run seed command:"
        Write-Host "  npm run seed"
        Write-Host ""
        Write-Host "Step 5: Copy your backend URL and use it for frontend VITE_GRAPHQL_URL"
    }
    "2" {
        Write-Host "🎨 Frontend Deployment Setup" -ForegroundColor Yellow
        Write-Host "=============================" -ForegroundColor Yellow
        Write-Host ""
        $backendUrl = Read-Host "Enter your backend GraphQL URL (e.g., https://your-app.railway.app/graphql)"
        Write-Host ""
        Write-Host "Step 1: Push your code to GitHub"
        Write-Host "  git add ."
        Write-Host "  git commit -m 'Frontend ready for deployment'"
        Write-Host "  git push origin main"
        Write-Host ""
        Write-Host "Step 2: Go to https://vercel.com"
        Write-Host "  - Sign up/login"
        Write-Host "  - Click 'New Project' → Import your GitHub repo"
        Write-Host "  - Set root directory to: frontend"
        Write-Host ""
        Write-Host "Step 3: Add Environment Variable:"
        Write-Host "  VITE_GRAPHQL_URL = $backendUrl"
        Write-Host ""
        Write-Host "Step 4: Deploy!"
    }
    "3" {
        Write-Host "🌐 Full Stack Deployment" -ForegroundColor Yellow
        Write-Host "=======================" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "We'll deploy backend first, then frontend."
        Write-Host ""
        Write-Host "=== BACKEND ===" -ForegroundColor Green
        Write-Host "1. Push code to GitHub"
        Write-Host "2. Deploy backend on Railway"
        Write-Host "3. Get backend URL"
        Write-Host ""
        Read-Host "Press Enter when backend is deployed and you have the URL"
        $backendUrl = Read-Host "Enter your backend GraphQL URL"
        Write-Host ""
        Write-Host "=== FRONTEND ===" -ForegroundColor Green
        Write-Host "1. Deploy frontend on Vercel"
        Write-Host "2. Set VITE_GRAPHQL_URL = $backendUrl"
        Write-Host "3. Deploy!"
    }
    default {
        Write-Host "Invalid choice" -ForegroundColor Red
        exit 1
    }
}

Write-Host ""
Write-Host "✅ Setup complete! Follow the steps above to deploy." -ForegroundColor Green



