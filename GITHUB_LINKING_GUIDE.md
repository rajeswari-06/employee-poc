# 🔗 How to Link Your Project to GitHub

## Quick Start (Easiest Method)

### Option 1: Use the Automated Script

1. Open PowerShell in your project folder
2. Run:
   ```powershell
   .\connect-github.ps1
   ```
3. Follow the prompts - the script will guide you through everything!

---

## Manual Step-by-Step Guide

### Step 1: Create a GitHub Repository

1. **Go to GitHub**: https://github.com/new
2. **Repository name**: `employee-management-poc` (or your preferred name)
3. **Description**: `Full Stack Employee Management System with React & GraphQL`
4. **Visibility**: Choose **Public** or **Private**
5. **⚠️ IMPORTANT**: Do NOT check any of these:
   - ❌ Add a README file
   - ❌ Add .gitignore
   - ❌ Choose a license
6. Click **"Create repository"**

### Step 2: Initialize Git (if not already done)

Open PowerShell or Terminal in your project root folder and run:

```powershell
# Check if git is initialized
git status

# If not initialized, run:
git init
```

### Step 3: Add All Files

```powershell
# Add all files to staging
git add .

# Check what will be committed
git status
```

### Step 4: Create Initial Commit

```powershell
# Create your first commit
git commit -m "Initial commit - Employee Management System

- Beautiful React frontend with modern UI
- GraphQL backend with Node.js
- Authentication & role-based access control
- Grid and tile views for employees
- Full CRUD operations"
```

### Step 5: Connect to GitHub Repository

Replace `YOUR_USERNAME` and `REPO_NAME` with your actual GitHub username and repository name:

```powershell
# Add GitHub as remote repository
git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git

# Example:
# git remote add origin https://github.com/johndoe/employee-management-poc.git
```

### Step 6: Rename Branch to Main

```powershell
# Rename branch to main (if needed)
git branch -M main
```

### Step 7: Push to GitHub

```powershell
# Push your code to GitHub
git push -u origin main
```

---

## Authentication Methods

### Method 1: Personal Access Token (Recommended)

If prompted for credentials:

1. **Username**: Your GitHub username
2. **Password**: Use a Personal Access Token (NOT your GitHub password)

#### Create Personal Access Token:

1. Go to: https://github.com/settings/tokens
2. Click **"Generate new token"** → **"Generate new token (classic)"**
3. **Note**: `Employee Management POC`
4. **Expiration**: Choose your preferred duration (90 days recommended)
5. **Select scopes**: Check ✅ **repo** (all repository permissions)
6. Click **"Generate token"**
7. **⚠️ COPY THE TOKEN IMMEDIATELY** (you won't see it again!)
8. Use this token as your password when pushing

### Method 2: GitHub CLI (If Installed)

If you have GitHub CLI installed:

```powershell
# Login to GitHub
gh auth login

# Create repo and push in one command
gh repo create employee-management-poc --public --source=. --remote=origin --push
```

### Method 3: SSH Keys (For Advanced Users)

1. Generate SSH key:
   ```powershell
   ssh-keygen -t ed25519 -C "your_email@example.com"
   ```

2. Add to SSH agent:
   ```powershell
   eval "$(ssh-agent -s)"
   ssh-add ~/.ssh/id_ed25519
   ```

3. Copy public key:
   ```powershell
   cat ~/.ssh/id_ed25519.pub
   ```

4. Add to GitHub: https://github.com/settings/keys
5. Use SSH URL instead:
   ```powershell
   git remote set-url origin git@github.com:YOUR_USERNAME/REPO_NAME.git
   ```

---

## Verify Your Connection

After pushing, verify everything worked:

1. **Visit your repository**: `https://github.com/YOUR_USERNAME/REPO_NAME`
2. **Check files**: You should see:
   - ✅ `backend/` folder
   - ✅ `frontend/` folder
   - ✅ `README.md`
   - ✅ `.gitignore`
3. **Check commits**: You should see your initial commit

---

## Common Issues & Solutions

### ❌ "remote origin already exists"

```powershell
# Remove existing remote
git remote remove origin

# Add new remote
git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git
```

### ❌ "Authentication failed"

- Use Personal Access Token instead of password
- Make sure token has `repo` permissions
- Token might have expired - generate a new one

### ❌ "Repository not found"

- Make sure you created the repository on GitHub first
- Check the repository URL is correct
- Verify your username is correct

### ❌ "Failed to push some refs"

```powershell
# Pull first (if repo has files)
git pull origin main --allow-unrelated-histories

# Then push
git push -u origin main
```

### ❌ "Permission denied (publickey)"

- Set up SSH keys (see Method 3 above)
- Or use HTTPS with Personal Access Token

---

## Future Updates

After initial setup, to push future changes:

```powershell
# Check what changed
git status

# Add changed files
git add .

# Commit changes
git commit -m "Description of your changes"

# Push to GitHub
git push
```

---

## Quick Reference Commands

```powershell
# Check status
git status

# Add all files
git add .

# Commit changes
git commit -m "Your commit message"

# Push to GitHub
git push

# Pull latest changes
git pull

# Check remote URL
git remote -v

# View commit history
git log --oneline
```

---

## Next Steps After Linking

✅ **Your code is now on GitHub!**

1. **Deploy Backend**: Connect Railway/Heroku to your GitHub repo
2. **Deploy Frontend**: Connect Vercel/Netlify to your GitHub repo
3. **Update README**: Add your deployed URLs to README.md
4. **Share**: Share your repository with others!

---

## Need Help?

- **GitHub Docs**: https://docs.github.com/en/get-started
- **Git Basics**: https://git-scm.com/doc
- **Personal Access Tokens**: https://github.com/settings/tokens

---

**🎉 Happy Coding!**


