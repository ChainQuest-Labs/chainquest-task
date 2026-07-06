@echo off
REM Commit and push the CI workflow fixes

echo.
echo ========================================
echo Committing CI Workflow Fixes
echo ========================================
echo.

echo [INFO] This will commit the npm ci fixes to Git
echo.

REM Check if git is initialized
if not exist ".git" (
    echo [ERROR] Git repository not initialized
    echo Please run git-setup.bat first
    pause
    exit /b 1
)

echo [STEP 1] Adding workflow files...
git add .github/workflows/
git add CI_FIX_SUMMARY.md

echo [STEP 2] Creating commit...
git commit -m "fix: Replace npm ci with npm install in CI workflows

- Fixed ci.yml to use npm install instead of npm ci
- Fixed frontend-ci.yml to use npm install
- Fixed pr-check.yml to use npm install with --ignore-scripts
- Fixed playwright-e2e.yml to use npm install
- Resolves npm ci error: EUSAGE package-lock.json required
- Added CI_FIX_SUMMARY.md documenting the fix

This change ensures CI/CD workflows work without requiring
perfectly synchronized package-lock.json files."

if errorlevel 1 (
    echo [ERROR] Commit failed
    echo.
    pause
    exit /b 1
)

echo [OK] Commit created successfully
echo.

set /p PUSH_NOW="Push to GitHub now? (y/n): "

if /i "%PUSH_NOW%"=="y" goto :push
if /i "%PUSH_NOW%"=="yes" goto :push

echo.
echo [INFO] Not pushing now. You can push later with:
echo   git push
echo.
goto :end

:push
echo.
echo [STEP 3] Pushing to GitHub...
git push

if errorlevel 1 (
    echo.
    echo [ERROR] Push failed
    echo.
    echo Make sure:
    echo   1. You have added the remote repository
    echo   2. You are authenticated (use Personal Access Token)
    echo   3. You have permissions to push
    echo.
    pause
    exit /b 1
)

echo.
echo [SUCCESS] Fix pushed to GitHub successfully!
echo.
echo The CI workflows should now work without npm ci errors.
echo.

:end
echo ========================================
echo Next Steps:
echo ========================================
echo.
echo 1. Check GitHub Actions tab in your repository
echo 2. Verify workflows are running
echo 3. Confirm no more npm ci errors
echo.
pause
