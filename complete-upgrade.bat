@echo off
echo ========================================
echo ChainQuest Task Marketplace
echo Node 24 Upgrade - Complete Process
echo ========================================
echo.

echo This script will:
echo 1. Regenerate all package-lock.json files
echo 2. Test the Docker build
echo 3. Commit all changes to Git
echo 4. Push to GitHub
echo.
echo Press Ctrl+C to cancel, or
pause

echo.
echo ========================================
echo STEP 1: Regenerate Package Lock Files
echo ========================================
echo.

call regenerate-lockfiles.bat
if %errorlevel% neq 0 (
    echo.
    echo ERROR: Failed to regenerate lock files!
    echo Please fix the errors above and try again.
    pause
    exit /b %errorlevel%
)

echo.
echo ========================================
echo STEP 2: Test Docker Build (Optional)
echo ========================================
echo.
echo Would you like to test the Docker build now?
echo This will take a few minutes.
echo.
set /p DOCKER_TEST="Test Docker build? (y/n): "

if /i "%DOCKER_TEST%"=="y" (
    echo.
    echo Building Docker containers...
    docker compose up -d --build
    if %errorlevel% neq 0 (
        echo.
        echo WARNING: Docker build had errors.
        echo You can still commit changes and fix Docker later.
        echo.
        set /p CONTINUE="Continue with Git commit? (y/n): "
        if /i not "%CONTINUE%"=="y" (
            echo Aborted.
            pause
            exit /b 1
        )
    ) else (
        echo.
        echo Docker build successful!
        echo.
        echo Containers are running. Check:
        echo - Frontend: http://localhost:3000
        echo - Backend: http://localhost:3001
        echo.
        echo Stopping containers...
        docker compose down
        echo.
    )
)

echo.
echo ========================================
echo STEP 3: Git Status
echo ========================================
echo.
git status
echo.

echo.
echo ========================================
echo STEP 4: Commit Changes
echo ========================================
echo.

set /p COMMIT="Commit and push changes to GitHub? (y/n): "
if /i not "%COMMIT%"=="y" (
    echo.
    echo Skipped commit. You can commit manually later with:
    echo   git add .
    echo   git commit -m "chore: Upgrade to Node 24 and regenerate lockfiles"
    echo   git push
    echo.
    pause
    exit /b 0
)

echo.
echo Staging all changes...
git add .

echo.
echo Committing changes...
git commit -m "chore: Upgrade to Node 24 and regenerate lockfiles"

if %errorlevel% neq 0 (
    echo.
    echo ERROR: Git commit failed!
    pause
    exit /b %errorlevel%
)

echo.
echo ========================================
echo STEP 5: Push to GitHub
echo ========================================
echo.

echo Pushing to origin/main...
git push

if %errorlevel% neq 0 (
    echo.
    echo ERROR: Git push failed!
    echo.
    echo You may need to:
    echo 1. Check your internet connection
    echo 2. Verify your GitHub credentials
    echo 3. Pull latest changes first: git pull --rebase
    echo.
    pause
    exit /b %errorlevel%
)

echo.
echo ========================================
echo SUCCESS! Node 24 Upgrade Complete
echo ========================================
echo.
echo All changes have been committed and pushed to GitHub.
echo.
echo Next steps:
echo 1. Check GitHub Actions: https://github.com/damianosakwe/blockchain-task-marketplace/actions
echo 2. Verify workflows are passing with Node 24
echo 3. No more Node 20 deprecation warnings!
echo.
echo To run the project locally:
echo   docker compose up -d --build
echo.
pause
