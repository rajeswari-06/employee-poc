# 🔗 Connect to GitHub - Quick Guide

## Method 1: Using the Script (Easiest)

Run this command in PowerShell:
```powershell
.\connect-github.ps1
```

The script will guide you through:
- ✅ Initializing Git (already done)
- ✅ Staging files
- ✅ Creating initial commit
- ✅ Connecting to GitHub
- ✅ Pushing your code

## Method 2: Manual Steps

### Step 1: Create GitHub Repository

1. Go to https://github.com/new
2. Repository name: `employee-management-poc` (or your choice)
3. Description: `Full Stack Employee Management POC`
4. Choose: **Public** or **Private**
5. ⚠️ **DO NOT** check:
   - ❌ Add a README file
   - ❌ Add .gitignore
   - ❌ Choose a license
6. Click **Create repository**

### Step 2: Connect Local Repository

After creating the repo, GitHub will show you commands. Use these:

```powershell
# Add all files
git add .

# Create initial commit
git commit -m "Initial commit - Employee Management POC"

# Add remote (replace with YOUR username and repo name)
git remote add origin https://github.com/YOUR_USERNAME/employee-management-poc.git

# Rename branch to main
git branch -M main

# Push to GitHub
git push -u origin main
```

### Step 3: Authentication

If you're asked for credentials:
- **Username**: Your GitHub username
- **Password**: Use a **Personal Access Token** (not your GitHub password)

#### Create Personal Access Token:
1. Go to: https://github.com/settings/tokens
2. Click "Generate new token" → "Generate new token (classic)"
3. Name: `Employee Management POC`
4. Select scopes: ✅ **repo** (all repo permissions)
5. Click "Generate token"
6. **Copy the token** (you won't see it again!)
7. Use this token as your password when pushing

## Method 3: Using GitHub CLI (If Installed)

If you have GitHub CLI installed:

```powershell
# Create repo and push in one command
gh repo create employee-management-poc --public --source=. --remote=origin --push
```

## Verify Connection

After pushing, verify:
1. Go to your GitHub repository URL
2. You should see all your files
3. Check that both `backend/` and `frontend/` folders are there

## Troubleshooting

### "Authentication failed"
- Use Personal Access Token instead of password
- Or set up SSH keys

### "Repository not found"
- Make sure you created the repository on GitHub first
- Check the repository URL is correct

### "Remote origin already exists"
```powershell
# Remove existing remote
git remote remove origin

# Add new remote
git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git
```

## Next Steps After Connecting

Once connected to GitHub:
1. ✅ Your code is backed up
2. ✅ Ready for deployment (Railway/Vercel can connect to GitHub)
3. ✅ Can collaborate with others
4. ✅ Version control is active

Run `.\setup-deployment.ps1` to deploy your app!



