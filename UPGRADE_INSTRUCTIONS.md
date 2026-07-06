# Node 24 Upgrade - Quick Start Guide

## Current Status ✅

All configuration files have been updated to use Node 24:
- ✅ Both Dockerfiles (backend & frontend) updated
- ✅ All GitHub Actions workflows updated (5 files)
- ✅ npm ci replaced with npm install in Dockerfiles

## What You Need To Do 🚀

### Step 1: Regenerate Package Lock Files

Run ONE of these commands in your terminal:

**Option A - Windows Command Prompt or PowerShell:**
```bash
.\regenerate-lockfiles.bat
```

**Option B - PowerShell (if batch doesn't work):**
```powershell
.\regenerate-lockfiles.ps1
```

This will:
- Delete old package-lock.json files
- Clean all node_modules folders
- Install fresh dependencies with Node 24
- Create new synchronized package-lock.json files

⏱️ **This will take 2-5 minutes depending on your internet speed**

### Step 2: Test Docker Build

After regenerating lock files, test the Docker build:

```bash
docker compose up -d --build
```

If successful, you should see:
- ✅ backend container running on port 3001
- ✅ frontend container running on port 3000
- ✅ redis and nginx containers running

### Step 3: Commit and Push Changes

```bash
# Stage all changes
git add .

# Commit with descriptive message
git commit -m "chore: Upgrade to Node 24 and regenerate lockfiles"

# Push to GitHub
git push
```

### Step 4: Verify GitHub Actions

After pushing:
1. Go to https://github.com/damianosakwe/blockchain-task-marketplace/actions
2. Check that all workflows are passing with Node 24
3. You should see no more Node 20 deprecation warnings

## What Changed? 📝

### Docker Images
- `FROM node:20-alpine` → `FROM node:24-alpine`
- `npm ci` → `npm install` (more forgiving of version differences)

### GitHub Actions
All 5 workflow files now use Node 24:
- ci.yml
- frontend-ci.yml
- pr-check.yml
- playwright-e2e.yml
- load-test.yml

### Package Lock Files
Will be regenerated with:
- Proper version synchronization
- Node 24 compatible dependency resolution
- Fixed picomatch and other version conflicts

## Troubleshooting 🔧

### If regenerate-lockfiles.bat fails:

1. **Check Node version:**
   ```bash
   node --version
   ```
   Should show v24.x.x or higher

2. **Clear npm cache:**
   ```bash
   npm cache clean --force
   ```

3. **Try manual regeneration:**
   ```bash
   # Root
   del package-lock.json
   npm install

   # Backend
   cd backend
   del package-lock.json
   npm install
   cd ..

   # Frontend
   cd frontend
   del package-lock.json
   npm install
   cd ..
   ```

### If Docker build fails:

1. **Clear Docker cache:**
   ```bash
   docker system prune -a
   ```

2. **Rebuild without cache:**
   ```bash
   docker compose build --no-cache
   docker compose up -d
   ```

## Why This Upgrade? 🎯

1. **Node 20 is being deprecated** - GitHub Actions shows warnings
2. **Better security** - Node 24 has latest security patches
3. **Better performance** - Improved V8 engine and optimizations
4. **Fix npm ci errors** - Resolves package-lock.json sync issues
5. **Future-proof** - Node 24 is the current LTS version

## Questions?

- See full details in `NODE24_UPGRADE_SUMMARY.md`
- Check Docker configuration: `docker-compose.yml`
- Review workflow files: `.github/workflows/*.yml`

---

**Ready?** Run `.\regenerate-lockfiles.bat` now! 🚀
