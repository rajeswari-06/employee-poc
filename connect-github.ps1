# GitHub Connection Script
# This script helps you connect your project to GitHub

Write-Host ""
Write-Host "╔════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║        Connect Project to GitHub                       ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# Step 1: Initialize Git
if (-not (Test-Path .git)) {
    Write-Host "📦 Initializing Git repository..." -ForegroundColor Yellow
    git init
    Write-Host "✅ Git initialized" -ForegroundColor Green
} else {
    Write-Host "✅ Git already initialized" -ForegroundColor Green
}

# Step 2: Check if files are staged
Write-Host ""
Write-Host "📝 Checking files..." -ForegroundColor Yellow
git add .
$status = git status --short
if ($status) {
    Write-Host "✅ Files ready to commit" -ForegroundColor Green
} else {
    Write-Host "ℹ️  No changes to commit" -ForegroundColor Cyan
}

# Step 3: Create initial commit
Write-Host ""
$commit = Read-Host "Would you like to create initial commit? (y/n)"
if ($commit -eq "y" -or $commit -eq "Y") {
    $message = Read-Host "Enter commit message (or press Enter for 'Initial commit')"
    if ([string]::IsNullOrWhiteSpace($message)) {
        $message = "Initial commit - Employee Management POC"
    }
    git add .
    git commit -m $message
    Write-Host "✅ Initial commit created" -ForegroundColor Green
}

# Step 4: Check for existing remote
Write-Host ""
$existingRemote = git remote get-url origin 2>$null
if ($existingRemote) {
    Write-Host "ℹ️  Existing remote found: $existingRemote" -ForegroundColor Cyan
    $change = Read-Host "Do you want to change it? (y/n)"
    if ($change -eq "y" -or $change -eq "Y") {
        git remote remove origin
        $existingRemote = $null
    }
}

# Step 5: Connect to GitHub
if (-not $existingRemote) {
    Write-Host ""
    Write-Host "🔗 GitHub Repository Setup" -ForegroundColor Yellow
    Write-Host "==========================" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "You need to create a GitHub repository first:" -ForegroundColor White
    Write-Host ""
    Write-Host "Option 1: Create via GitHub Website" -ForegroundColor Cyan
    Write-Host "  1. Go to: https://github.com/new" -ForegroundColor White
    Write-Host "  2. Repository name: employee-management-poc" -ForegroundColor White
    Write-Host "  3. Description: Full Stack Employee Management POC" -ForegroundColor White
    Write-Host "  4. Choose: Public or Private" -ForegroundColor White
    Write-Host "  5. DO NOT initialize with README, .gitignore, or license" -ForegroundColor Yellow
    Write-Host "  6. Click 'Create repository'" -ForegroundColor White
    Write-Host ""
    Write-Host "Option 2: Create via GitHub CLI (if installed)" -ForegroundColor Cyan
    Write-Host "  Run: gh repo create employee-management-poc --public --source=. --remote=origin --push" -ForegroundColor White
    Write-Host ""
    
    $repoUrl = Read-Host "Enter your GitHub repository URL (e.g., https://github.com/username/repo-name.git)"
    
    if ($repoUrl) {
        # Remove .git if user included it, we'll add it
        $repoUrl = $repoUrl -replace '\.git$', ''
        if (-not $repoUrl.EndsWith('.git')) {
            $repoUrl = "$repoUrl.git"
        }
        
        Write-Host ""
        Write-Host "🔗 Adding remote repository..." -ForegroundColor Yellow
        git remote add origin $repoUrl
        Write-Host "✅ Remote added: $repoUrl" -ForegroundColor Green
        
        Write-Host ""
        $branch = Read-Host "Enter branch name (default: main)"
        if ([string]::IsNullOrWhiteSpace($branch)) {
            $branch = "main"
        }
        
        # Rename branch to main if needed
        $currentBranch = git branch --show-current
        if ($currentBranch -ne $branch) {
            git branch -M $branch
        }
        
        Write-Host ""
        Write-Host "📤 Pushing to GitHub..." -ForegroundColor Yellow
        Write-Host "   This may ask for your GitHub credentials" -ForegroundColor Cyan
        Write-Host ""
        
        $push = Read-Host "Ready to push? (y/n)"
        if ($push -eq "y" -or $push -eq "Y") {
            try {
                git push -u origin $branch
                Write-Host ""
                Write-Host "✅ Successfully pushed to GitHub!" -ForegroundColor Green
                Write-Host ""
                Write-Host "🎉 Your repository is now connected!" -ForegroundColor Green
                Write-Host "   View it at: $($repoUrl -replace '\.git$', '')" -ForegroundColor Cyan
            } catch {
                Write-Host ""
                Write-Host "❌ Push failed. Common issues:" -ForegroundColor Red
                Write-Host "   1. Authentication required - use GitHub CLI or Personal Access Token" -ForegroundColor Yellow
                Write-Host "   2. Repository doesn't exist - make sure you created it on GitHub" -ForegroundColor Yellow
                Write-Host "   3. Wrong URL - verify the repository URL" -ForegroundColor Yellow
                Write-Host ""
                Write-Host "💡 Tip: You can push manually later with:" -ForegroundColor Cyan
                Write-Host "   git push -u origin $branch" -ForegroundColor White
            }
        } else {
            Write-Host ""
            Write-Host "ℹ️  You can push later with:" -ForegroundColor Cyan
            Write-Host "   git push -u origin $branch" -ForegroundColor White
        }
    } else {
        Write-Host ""
        Write-Host "ℹ️  You can add the remote later with:" -ForegroundColor Cyan
        Write-Host "   git remote add origin <your-repo-url>" -ForegroundColor White
        Write-Host "   git push -u origin main" -ForegroundColor White
    }
} else {
    Write-Host ""
    Write-Host "✅ Already connected to: $existingRemote" -ForegroundColor Green
    Write-Host ""
    $push = Read-Host "Would you like to push your code now? (y/n)"
    if ($push -eq "y" -or $push -eq "Y") {
        $branch = git branch --show-current
        git push -u origin $branch
        Write-Host "✅ Code pushed!" -ForegroundColor Green
    }
}

Write-Host ""
Write-Host "📋 Next Steps:" -ForegroundColor Yellow
Write-Host "   1. Your code is now on GitHub" -ForegroundColor White
Write-Host "   2. You can deploy to Railway/Vercel using the GitHub repo" -ForegroundColor White
Write-Host "   3. Run .\setup-deployment.ps1 for deployment help" -ForegroundColor White
Write-Host ""



