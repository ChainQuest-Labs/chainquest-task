# GitHub Push Guide - ChainQuest Task Marketplace

This guide will help you push the project to GitHub.

---

## Prerequisites

Before pushing to GitHub, you need:

1. **GitHub Account** - Create one at https://github.com if you don't have one
2. **Git Installed** ✅ (Already verified - version 2.53.0)
3. **GitHub Repository** - We'll create this together

---

## Step 1: Create GitHub Repository

### Option A: Create Organization Repository (Recommended)

1. Go to https://github.com
2. Click the **"+"** icon in the top-right corner
3. Select **"New organization"**
4. Choose **"Create a free organization"**
5. Enter organization name: **ChainQuestLabs**
6. Enter contact email and continue
7. Skip adding members for now
8. Once created, click **"Create a new repository"**
9. Repository name: **blockchain-task-marketplace**
10. Description: **"A decentralized task marketplace platform built on Stellar blockchain"**
11. Choose **Public** or **Private**
12. **DO NOT** initialize with README, .gitignore, or license (we already have these)
13. Click **"Create repository"**

### Option B: Create Personal Repository (Alternative)

1. Go to https://github.com
2. Click the **"+"** icon in the top-right corner
3. Select **"New repository"**
4. Owner: Your username
5. Repository name: **blockchain-task-marketplace**
6. Description: **"A decentralized task marketplace platform built on Stellar blockchain"**
7. Choose **Public** or **Private**
8. **DO NOT** initialize with README, .gitignore, or license
9. Click **"Create repository"**

---

## Step 2: Configure Git (First Time Only)

If this is your first time using Git, configure your identity:

```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

---

## Step 3: Initialize and Push

### For Organization (ChainQuestLabs)

After creating the repository on GitHub, GitHub will show you the repository URL.
It will look like: `https://github.com/ChainQuestLabs/blockchain-task-marketplace.git`

Run these commands in PowerShell:

```powershell
# Navigate to project directory
cd "c:\Users\USER\OneDrive\Music\st 3\blockchain-task-marketplace"

# Initialize git repository
git init

# Add all files
git add .

# Create initial commit
git commit -m "Initial commit: ChainQuest Task Marketplace"

# Add remote repository (replace with your actual URL)
git remote add origin https://github.com/ChainQuestLabs/blockchain-task-marketplace.git

# Rename branch to main (if needed)
git branch -M main

# Push to GitHub
git push -u origin main
```

### For Personal Repository

```powershell
# Navigate to project directory
cd "c:\Users\USER\OneDrive\Music\st 3\blockchain-task-marketplace"

# Initialize git repository
git init

# Add all files
git add .

# Create initial commit
git commit -m "Initial commit: ChainQuest Task Marketplace"

# Add remote repository (replace YOUR_USERNAME with your GitHub username)
git remote add origin https://github.com/YOUR_USERNAME/blockchain-task-marketplace.git

# Rename branch to main
git branch -M main

# Push to GitHub
git push -u origin main
```

---

## Step 4: Authentication

When you run `git push`, you'll need to authenticate. You have two options:

### Option A: Personal Access Token (Recommended)

1. Go to GitHub Settings: https://github.com/settings/tokens
2. Click **"Generate new token"** → **"Generate new token (classic)"**
3. Give it a name: "ChainQuest Task Marketplace"
4. Select scopes:
   - ✅ **repo** (Full control of private repositories)
   - ✅ **workflow** (Update GitHub Action workflows)
5. Click **"Generate token"**
6. **COPY THE TOKEN** (you won't see it again!)
7. When prompted for password during `git push`, paste the token

### Option B: GitHub CLI (Alternative)

```powershell
# Install GitHub CLI (if not already installed)
winget install --id GitHub.cli

# Authenticate
gh auth login

# Follow the prompts
```

---

## Step 5: Verify Push

After pushing, verify on GitHub:

1. Go to your repository URL
2. You should see all files and folders
3. README.md should display automatically

---

## Common Issues and Solutions

### Issue 1: "Permission denied"

**Solution:** Make sure you're using the correct authentication method (Personal Access Token or SSH key)

### Issue 2: "Remote already exists"

**Solution:**
```bash
git remote remove origin
git remote add origin https://github.com/YOUR_ORG/blockchain-task-marketplace.git
```

### Issue 3: "Failed to push some refs"

**Solution:**
```bash
git pull origin main --rebase
git push -u origin main
```

### Issue 4: "Could not read from remote repository"

**Solution:** Check your repository URL is correct:
```bash
git remote -v
```

---

## Step 6: Update README Badge

After pushing, update the CI badge in README.md:

1. Open `README.md`
2. Find the first line:
   ```markdown
   ![CI](https://github.com/ChainQuestLabs/blockchain-task-marketplace/actions/workflows/ci.yml/badge.svg)
   ```
3. Make sure the URL matches your actual organization/username

---

## Step 7: Configure GitHub Repository Settings

### Enable GitHub Actions

1. Go to repository **Settings** → **Actions** → **General**
2. Under **"Actions permissions"**, select **"Allow all actions and reusable workflows"**
3. Click **"Save"**

### Add Repository Secrets

For CI/CD to work, add these secrets:

1. Go to **Settings** → **Secrets and variables** → **Actions**
2. Click **"New repository secret"**
3. Add these secrets:

| Secret Name | Description | How to Generate |
|-------------|-------------|-----------------|
| `GITHUB_WEBHOOK_SECRET` | For webhook validation | `openssl rand -hex 20` |
| `ADMIN_API_KEY_HASH` | For admin endpoints | `node scripts/hash-admin-key.js` |
| `MAINTAINER_PUBLIC_KEY` | Stellar public key | Your Stellar account |
| `ARBITER_ADDRESS` | Arbiter's Stellar address | Arbiter's Stellar account |
| `SOROBAN_CONTRACT_ID` | Deployed contract ID | After deploying contract |

### Configure Branch Protection (Optional but Recommended)

1. Go to **Settings** → **Branches**
2. Click **"Add rule"**
3. Branch name pattern: `main`
4. Enable:
   - ✅ Require pull request reviews before merging
   - ✅ Require status checks to pass before merging
   - ✅ Require branches to be up to date before merging
5. Click **"Create"**

---

## Complete Command Sequence

Here's the complete sequence for quick reference:

```powershell
# Navigate to project
cd "c:\Users\USER\OneDrive\Music\st 3\blockchain-task-marketplace"

# Check current status
git status

# If not initialized, initialize
git init

# Add all files
git add .

# Check what will be committed
git status

# Commit
git commit -m "Initial commit: ChainQuest Task Marketplace - Complete rebranding with full test suite, CI/CD pipelines, and documentation"

# Add remote (replace with your actual URL)
git remote add origin https://github.com/ChainQuestLabs/blockchain-task-marketplace.git

# Verify remote
git remote -v

# Rename branch to main
git branch -M main

# Push to GitHub
git push -u origin main
```

---

## After Successful Push

1. ✅ Verify all files are on GitHub
2. ✅ Check that README.md displays correctly
3. ✅ Configure repository secrets
4. ✅ Enable GitHub Actions
5. ✅ Wait for CI workflows to run
6. ✅ Review CI results
7. ✅ Set up branch protection rules
8. ✅ Update repository description and topics
9. ✅ Add repository topics: `blockchain`, `stellar`, `soroban`, `bounty`, `task-marketplace`, `smart-contracts`

---

## Repository Topics to Add

On your GitHub repository page:

1. Click the **gear icon** next to "About"
2. Add these topics:
   - blockchain
   - stellar
   - soroban
   - smart-contracts
   - bounty-board
   - task-marketplace
   - decentralized
   - typescript
   - react
   - rust
   - nodejs
   - express

---

## Next Steps After Push

1. **Deploy Contract** - See `docs/deployment.md`
2. **Deploy Backend** - Render/Railway/Heroku
3. **Deploy Frontend** - Vercel/Netlify
4. **Set Up Domain** - chainquest-marketplace.com
5. **Configure Monitoring** - Error tracking, logging
6. **Launch** - Share with community!

---

## Getting Help

If you encounter issues:

1. Check the error message carefully
2. Search GitHub for similar issues
3. Check Git documentation: https://git-scm.com/doc
4. Ask on GitHub Discussions (after repository is created)

---

**Good luck with your GitHub push! 🚀**
