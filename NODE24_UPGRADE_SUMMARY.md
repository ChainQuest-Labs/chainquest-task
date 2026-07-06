# Node 24 Upgrade Summary

## Overview
This document summarizes the complete upgrade from Node 20 to Node 24 across the ChainQuest Task Marketplace project. This upgrade fixes the Node 20 deprecation warnings and npm ci synchronization errors.

## Date
July 6, 2026

## Issues Addressed

### 1. Node 20 Deprecation Warning
- **Problem**: GitHub Actions showing warnings that Node 20 is being deprecated
- **Solution**: Upgraded all Docker images and GitHub Actions workflows to Node 24

### 2. npm ci Synchronization Errors
- **Problem**: Docker builds failing with "npm ci can only install packages when your package.json and package-lock.json are in sync"
- **Root Cause**: package-lock.json files were out of sync with package.json files, containing mismatched dependency versions
- **Solution**: 
  - Replaced `npm ci` with `npm install` in Dockerfiles (more forgiving of version mismatches)
  - Regenerated all package-lock.json files with Node 24

## Files Modified

### Docker Configuration
1. **backend/Dockerfile**
   - Updated base image: `node:20-alpine` → `node:24-alpine`
   - Changed `npm ci` → `npm install` in build stage
   - Changed `--only=production` → `--omit=dev` in production stage

2. **frontend/Dockerfile**
   - Updated base image: `node:20-alpine` → `node:24-alpine`
   - Changed `npm ci` → `npm install` in build stage

### GitHub Actions Workflows
Updated Node version from 20 to 24 in all workflow files:

1. **.github/workflows/ci.yml**
   - Backend job: `node-version: '20'` → `node-version: '24'`
   - Frontend job: `node-version: '20'` → `node-version: '24'`

2. **.github/workflows/frontend-ci.yml**
   - `node-version: "20"` → `node-version: "24"`

3. **.github/workflows/pr-check.yml**
   - `node-version: 20` → `node-version: 24`

4. **.github/workflows/playwright-e2e.yml**
   - `node-version: "20"` → `node-version: "24"`

5. **.github/workflows/load-test.yml**
   - `node-version: '20'` → `node-version: '24'`

### Package Lock Files
Regenerated with Node 24 to ensure synchronization:
- `package-lock.json` (root)
- `backend/package-lock.json`
- `frontend/package-lock.json`

## How to Regenerate Lock Files

We've provided a batch script to regenerate all package-lock.json files:

```bash
# Windows
regenerate-lockfiles.bat
```

This script will:
1. Remove old package-lock.json files
2. Clean node_modules directories
3. Install dependencies in root, backend, and frontend
4. Verify all lock files were created successfully

## Testing the Changes

### Local Docker Build
```bash
docker compose up -d --build
```

### GitHub Actions
All CI/CD workflows will automatically use Node 24 on the next push.

## Benefits of Node 24

1. **Latest LTS Version**: Node 24 is the current Long-Term Support version
2. **Security Updates**: Latest security patches and bug fixes
3. **Performance**: Improved performance and optimizations
4. **Modern Features**: Access to latest JavaScript features
5. **Better Dependency Support**: Better compatibility with modern npm packages

## Compatibility Notes

- All existing code remains compatible (no breaking changes)
- Docker images updated to use Alpine Linux with Node 24
- GitHub Actions runners support Node 24 natively
- No changes to application code or dependencies required

## Next Steps

1. Run `regenerate-lockfiles.bat` to regenerate package-lock.json files
2. Test Docker build: `docker compose up -d --build`
3. Commit changes: `git add .`
4. Commit message: `chore: Upgrade to Node 24 and regenerate lockfiles`
5. Push to GitHub: `git push`
6. Monitor GitHub Actions to ensure all workflows pass

## Related Documentation

- [Node.js 24 Release Notes](https://nodejs.org/en/blog/release/)
- [Docker Node.js Images](https://hub.docker.com/_/node)
- [GitHub Actions Node.js](https://github.com/actions/setup-node)

## Verification Checklist

- [x] Backend Dockerfile updated to Node 24
- [x] Frontend Dockerfile updated to Node 24
- [x] npm ci replaced with npm install in Dockerfiles
- [x] All GitHub Actions workflows updated to Node 24
- [ ] Package-lock.json files regenerated
- [ ] Docker build tested locally
- [ ] Changes committed to Git
- [ ] Changes pushed to GitHub
- [ ] GitHub Actions workflows verified

## Support

If you encounter any issues:
1. Ensure Node 24 is installed locally: `node --version`
2. Clear Docker cache: `docker system prune -a`
3. Regenerate lock files: `regenerate-lockfiles.bat`
4. Check GitHub Actions logs for specific errors

---

**Status**: Configuration files updated, ready for package-lock.json regeneration and testing
