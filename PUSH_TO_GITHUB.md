# Push to GitHub - Simple Steps

Follow these steps to push your ChainQuest Task Marketplace project to GitHub.

---

## 🚀 Quick Method (Using Scripts)

### Option 1: Using Batch Script (Recommended for Windows)

1. **Double-click** `git-setup.bat` in the project folder
2. Follow the on-screen prompts
3. Done!

### Option 2: Using PowerShell Script

1. Right-click on `git-setup.ps1`
2. Select **"Run with PowerShell"**
3. If you get an error, run PowerShell as Administrator and execute:
   ```powershell
   Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
   ```
4. Try again
5. Follow the on-screen prompts

---

## 📝 Manual Method (Step by Step)

### Step 1: Create GitHub Repository

1. Go to **https://github.com**
2. Sign in to your account
3. Click the **"+"** icon (top-right)
4. Select **"New repository"**
5. Fill in:
   - **Repository name:** `blockchain-task-marketplace`
   - **Description:** "A decentralized task marketplace platform built on Stellar blockchain"
   - **Visibility:** Public or Private (your choice)
   - **DO NOT** check "Initialize with README"
6. Click **"Create repository"**
7. **COPY** the repository URL (it will look like: `https://github.com/YOUR_USERNAME/blockchain-task-marketplace.git`)

### Step 2: Open Command Prompt or PowerShell

1. Press **Windows Key + R**
2. Type: `cmd` or `powershell`
3. Press **Enter**

### Step 3: Navigate to Project

```bash
cd "c:\Users\USER\OneDrive\Music\st 3\blockchain-task-marketplace"
```

### Step 4: Initialize Git (if not already done)

```bash
git init
```

### Step 5: Configure Git (First Time Only)

Replace with your actual name and email:

```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

### Step 6: Add All Files

```bash
git add .
```

### Step 7: Create Initial Commit

```bash
git commit -m "Initial commit: ChainQuest Task Marketplace"
```

### Step 8: Add Remote Repository

Replace `YOUR_USERNAME` with your actual GitHub username:

```bash
git remote add origin https://github.com/YOUR_USERNAME/blockchain-task-marketplace.git
```

### Step 9: Rename Branch to Main

```bash
git branch -M main
```

### Step 10: Push to GitHub

```bash
git push -u origin main
```

---

## 🔐 Authentication

When you push, GitHub will ask for authentication:

### Method 1: Personal Access Token (Recommended)

1. Go to **https://github.com/settings/tokens**
2. Click **"Generate new token"** → **"Generate new token (classic)"**
3. Give it a name: "ChainQuest Task Marketplace"
4. Select scopes:
   - ✅ **repo** (Full control of repositories)
   - ✅ **workflow** (Update workflows)
5. Click **"Generate token"**
6. **COPY THE TOKEN** (you won't see it again!)
7. When Git asks for username: Enter your GitHub username
8. When Git asks for password: **Paste the token** (not your password!)

### Method 2: GitHub CLI (Alternative)

If you have GitHub CLI installed:

```bash
gh auth login
```

Follow the prompts.

---

## ✅ Verify Push

1. Go to your repository on GitHub
2. You should see all files and folders
3. README.md should display automatically

---

## 🎯 After Pushing

### 1. Enable GitHub Actions

1. Go to your repository on GitHub
2. Click **"Settings"** tab
3. Click **"Actions"** → **"General"**
4. Select **"Allow all actions and reusable workflows"**
5. Click **"Save"**

### 2. Add Repository Secrets

1. Go to **"Settings"** → **"Secrets and variables"** → **"Actions"**
2. Click **"New repository secret"**
3. Add these secrets one by one:

| Secret Name | How to Get It |
|-------------|---------------|
| `GITHUB_WEBHOOK_SECRET` | Run in terminal: `openssl rand -hex 20` |
| `ADMIN_API_KEY_HASH` | Run: `node scripts/hash-admin-key.js` |
| `MAINTAINER_PUBLIC_KEY` | Your Stellar public key |
| `ARBITER_ADDRESS` | Arbiter's Stellar public key |
| `SOROBAN_CONTRACT_ID` | After deploying contract |

### 3. Update Badge URL

1. Open `README.md`
2. Find the first line with the CI badge
3. Update to match your repository:
   ```markdown
   ![CI](https://github.com/YOUR_USERNAME/blockchain-task-marketplace/actions/workflows/ci.yml/badge.svg)
   ```

### 4. Add Repository Topics

On your repository page:

1. Click the gear icon next to "About"
2. Add topics: `blockchain`, `stellar`, `soroban`, `smart-contracts`, `bounty-board`, `task-marketplace`, `typescript`, `react`, `rust`
3. Click **"Save changes"**

---

## 🐛 Common Issues

### Issue 1: "Permission denied"

**Cause:** Authentication failed

**Solution:** Use Personal Access Token instead of password

### Issue 2: "Remote already exists"

**Solution:**
```bash
git remote remove origin
git remote add origin https://github.com/YOUR_USERNAME/blockchain-task-marketplace.git
```

### Issue 3: "Failed to push some refs"

**Solution:**
```bash
git pull origin main --rebase
git push -u origin main
```

### Issue 4: "Nothing to commit"

**Cause:** Files already committed

**Solution:** Just push:
```bash
git push -u origin main
```

---

## 📞 Need Help?

- **Detailed Guide:** See `GITHUB_PUSH_GUIDE.md`
- **Git Documentation:** https://git-scm.com/doc
- **GitHub Help:** https://docs.github.com/

---

## ✨ You're All Set!

Once pushed, your project is on GitHub and ready for:

- ✅ Collaboration
- ✅ CI/CD automation
- ✅ Version control
- ✅ Code reviews
- ✅ Issue tracking
- ✅ Public/private sharing

**Congratulations! 🎉**
