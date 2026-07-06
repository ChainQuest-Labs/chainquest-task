@echo off
REM ChainQuest Task Marketplace - Git Setup Script
REM This script will help you initialize Git and prepare for pushing to GitHub

echo.
echo ========================================
echo ChainQuest Task Marketplace
echo Git Setup and Push Helper
echo ========================================
echo.

REM Check if git is installed
git --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Git is not installed!
    echo Please install Git from: https://git-scm.com/
    pause
    exit /b 1
)

echo [OK] Git is installed
echo.

REM Check if already initialized
if exist ".git" (
    echo [INFO] Git repository already initialized
    echo.
    goto :configure_remote
)

echo [STEP 1] Initializing Git repository...
git init
if errorlevel 1 (
    echo [ERROR] Failed to initialize Git
    pause
    exit /b 1
)
echo [OK] Git initialized
echo.

:configure_git
echo [STEP 2] Configure Git identity (if needed)
echo.
git config user.name >nul 2>&1
if errorlevel 1 (
    echo You need to configure your Git identity.
    echo.
    set /p GIT_NAME="Enter your name: "
    set /p GIT_EMAIL="Enter your email: "
    git config --global user.name "%GIT_NAME%"
    git config --global user.email "%GIT_EMAIL%"
    echo [OK] Git identity configured
) else (
    echo [INFO] Git identity already configured
    git config user.name
    git config user.email
)
echo.

:add_files
echo [STEP 3] Adding files to Git...
git add .
if errorlevel 1 (
    echo [ERROR] Failed to add files
    pause
    exit /b 1
)
echo [OK] Files added
echo.

echo [STEP 4] Checking what will be committed...
git status
echo.

:commit
echo [STEP 5] Creating initial commit...
git commit -m "Initial commit: ChainQuest Task Marketplace - Complete rebranding with full test suite, CI/CD pipelines, and documentation"
if errorlevel 1 (
    echo [WARNING] Commit may have failed or nothing to commit
    echo.
)
echo [OK] Commit created
echo.

:configure_remote
echo [STEP 6] Configure remote repository
echo.
echo Before proceeding, you need to create a repository on GitHub:
echo.
echo Option A - Organization Repository (Recommended):
echo   1. Go to https://github.com
echo   2. Create organization: ChainQuestLabs
echo   3. Create repository: blockchain-task-marketplace
echo   4. Copy the repository URL
echo.
echo Option B - Personal Repository:
echo   1. Go to https://github.com
echo   2. Create repository: blockchain-task-marketplace
echo   3. Copy the repository URL
echo.
echo Example URLs:
echo   Organization: https://github.com/ChainQuestLabs/blockchain-task-marketplace.git
echo   Personal:     https://github.com/YOUR_USERNAME/blockchain-task-marketplace.git
echo.

set /p REPO_URL="Enter your GitHub repository URL: "

if "%REPO_URL%"=="" (
    echo [ERROR] No URL provided
    pause
    exit /b 1
)

REM Check if remote already exists
git remote | findstr /C:"origin" >nul 2>&1
if not errorlevel 1 (
    echo [INFO] Remote 'origin' already exists. Removing it...
    git remote remove origin
)

echo [INFO] Adding remote repository...
git remote add origin %REPO_URL%
if errorlevel 1 (
    echo [ERROR] Failed to add remote
    pause
    exit /b 1
)
echo [OK] Remote added
echo.

echo [STEP 7] Verifying remote...
git remote -v
echo.

:rename_branch
echo [STEP 8] Renaming branch to 'main'...
git branch -M main
if errorlevel 1 (
    echo [WARNING] Failed to rename branch (may already be main)
)
echo [OK] Branch ready
echo.

:push_prompt
echo [STEP 9] Ready to push to GitHub
echo.
echo When you push, you will need to authenticate:
echo   - Use your Personal Access Token (recommended)
echo   - Or use GitHub CLI (gh auth login)
echo.
echo To generate a Personal Access Token:
echo   1. Go to https://github.com/settings/tokens
echo   2. Generate new token (classic)
echo   3. Select 'repo' and 'workflow' scopes
echo   4. Copy the token
echo   5. Use it as password when pushing
echo.

set /p PUSH_NOW="Push to GitHub now? (y/n): "

if /i "%PUSH_NOW%"=="y" goto :push
if /i "%PUSH_NOW%"=="yes" goto :push

echo.
echo [INFO] Not pushing now. You can push later with:
echo   git push -u origin main
echo.
goto :end

:push
echo.
echo [STEP 10] Pushing to GitHub...
echo.
git push -u origin main
if errorlevel 1 (
    echo.
    echo [ERROR] Push failed!
    echo.
    echo Common issues:
    echo   1. Authentication failed - use Personal Access Token
    echo   2. Repository doesn't exist - create it on GitHub first
    echo   3. Wrong URL - verify with: git remote -v
    echo.
    echo Try again with: git push -u origin main
    echo.
    pause
    exit /b 1
)

echo.
echo [SUCCESS] Successfully pushed to GitHub!
echo.

:end
echo ========================================
echo Next Steps:
echo ========================================
echo.
echo 1. Visit your repository on GitHub
echo 2. Verify all files are there
echo 3. Configure repository secrets (see GITHUB_PUSH_GUIDE.md)
echo 4. Enable GitHub Actions
echo 5. Set up branch protection rules
echo.
echo For detailed instructions, see: GITHUB_PUSH_GUIDE.md
echo.

pause
