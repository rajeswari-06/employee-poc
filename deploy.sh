#!/bin/bash

# Employee Management POC - Deployment Script
# This script helps automate the deployment process

echo "🚀 Employee Management POC - Deployment Helper"
echo "=============================================="
echo ""

# Check if user wants to deploy backend or frontend
read -p "Deploy (1) Backend, (2) Frontend, or (3) Both? [1/2/3]: " choice

case $choice in
  1)
    echo "📦 Backend Deployment Setup"
    echo "============================"
    echo ""
    echo "Step 1: Push your code to GitHub"
    echo "  git add ."
    echo "  git commit -m 'Ready for deployment'"
    echo "  git push origin main"
    echo ""
    echo "Step 2: Go to https://railway.app"
    echo "  - Sign up/login"
    echo "  - Click 'New Project' → 'Deploy from GitHub repo'"
    echo "  - Select your repository"
    echo "  - Set root directory to: backend"
    echo ""
    echo "Step 3: Add Environment Variables in Railway:"
    echo "  - DATABASE_URL: (Auto-created by Railway PostgreSQL)"
    echo "  - JWT_SECRET: $(openssl rand -hex 32)"
    echo "  - NODE_ENV: production"
    echo ""
    echo "Step 4: After deployment, run seed command:"
    echo "  npm run seed"
    echo ""
    echo "Step 5: Copy your backend URL and use it for frontend VITE_GRAPHQL_URL"
    ;;
  2)
    echo "🎨 Frontend Deployment Setup"
    echo "============================="
    echo ""
    read -p "Enter your backend GraphQL URL (e.g., https://your-app.railway.app/graphql): " backend_url
    echo ""
    echo "Step 1: Push your code to GitHub"
    echo "  git add ."
    echo "  git commit -m 'Frontend ready for deployment'"
    echo "  git push origin main
    echo ""
    echo "Step 2: Go to https://vercel.com"
    echo "  - Sign up/login"
    echo "  - Click 'New Project' → Import your GitHub repo"
    echo "  - Set root directory to: frontend"
    echo ""
    echo "Step 3: Add Environment Variable:"
    echo "  VITE_GRAPHQL_URL = $backend_url"
    echo ""
    echo "Step 4: Deploy!"
    ;;
  3)
    echo "🌐 Full Stack Deployment"
    echo "======================="
    echo ""
    echo "We'll deploy backend first, then frontend."
    echo ""
    echo "=== BACKEND ==="
    echo "1. Push code to GitHub"
    echo "2. Deploy backend on Railway"
    echo "3. Get backend URL"
    echo ""
    read -p "Press Enter when backend is deployed and you have the URL..."
    read -p "Enter your backend GraphQL URL: " backend_url
    echo ""
    echo "=== FRONTEND ==="
    echo "1. Deploy frontend on Vercel"
    echo "2. Set VITE_GRAPHQL_URL = $backend_url"
    echo "3. Deploy!"
    ;;
  *)
    echo "Invalid choice"
    exit 1
    ;;
esac

echo ""
echo "✅ Setup complete! Follow the steps above to deploy."



