# ChainQuest Task Marketplace - Git Setup Script (PowerShell)
# This script will help you initialize Git and prepare for pushing to GitHub

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "ChainQuest Task Marketplace" -ForegroundColor Cyan
Write-Host "Git Setup and Push Helper" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if git is installed
try {
    $gitVersion = git --version
    Write-Host "[OK] Git is installed: $gitVersion" -ForegroundColor Green
    Write-Host ""
} catch {
    Write-Host "[ERROR] Git is not installed!" -ForegroundColor Red
    Write-Host "Please install Git from: https://git-scm.com/" -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 1
}

# Check if already initialized
if (Test-Path ".git") {
    Write-Host "[INFO] Git repository already initialized" -ForegroundColor Yellow
    Write-Host ""
} else {
    Write-Host "[STEP 1] Initializing Git repository..." -ForegroundColor Cyan
    git init
    Write-Host "[OK] Git initialized" -ForegroundColor Green
    Write-Host ""
}

# Configure Git identity
Write-Host "[STEP 2] Configure Git identity" -ForegroundColor Cyan
Write-Host ""

try {
    $userName = git config user.name
    $userEmail = git config user.email
    
    if ($userName -and $userEmail) {
        Write-Host "[INFO] Git identity already configured:" -ForegroundColor Yellow
        Write-Host "  Name: $userName"
        Write-Host "  Email: $userEmail"
    } else {
        throw "Not configured"
    }
} catch {
    Write-Host "You need to configure your Git identity." -ForegroundColor Yellow
    Write-Host ""
    $name = Read-Host "Enter your name"
    $email = Read-Host "Enter your email"
    
    git config --global user.name "$name"
    git config --global user.email "$email"
    
    Write-Host "[OK] Git identity configured" -ForegroundColor Green
}
Write-Host ""

# Add files
Write-Host "[STEP 3] Adding files to Git..." -ForegroundColor Cyan
git add .
Write-Host "[OK] Files added" -ForegroundColor Green
Write-Host ""

# Show status
Write-Host "[STEP 4] Checking what will be committed..." -ForegroundColor Cyan
git status
Write-Host ""

# Create commit
Write-Host "[STEP 5] Creating initial commit..." -ForegroundColor Cyan
$commitMessage = "Initial commit: ChainQuest Task Marketplace - Complete rebranding with full test suite, CI/CD pipelines, and documentation"

try {
    git commit -m "$commitMessage"
    Write-Host "[OK] Commit created" -ForegroundColor Green
} catch {
    Write-Host "[WARNING] Commit may have failed or nothing to commit" -ForegroundColor Yellow
}
Write-Host ""

# Configure remote
Write-Host "[STEP 6] Configure remote repository" -ForegroundColor Cyan
Write-Host ""
Write-Host "Before proceeding, you need to create a repository on GitHub:" -ForegroundColor Yellow
Write-Host ""
Write-Host "Option A - Organization Repository (Recommended):" -ForegroundColor White
Write-Host "  1. Go to https://github.com" -ForegroundColor Gray
Write-Host "  2. Create organization: ChainQuestLabs" -ForegroundColor Gray
Write-Host "  3. Create repository: blockchain-task-marketplace" -ForegroundColor Gray
Write-Host "  4. Copy the repository URL" -ForegroundColor Gray
Write-Host ""
Write-Host "Option B - Personal Repository:" -ForegroundColor White
Write-Host "  1. Go to https://github.com" -ForegroundColor Gray
Write-Host "  2. Create repository: blockchain-task-marketplace" -ForegroundColor Gray
Write-Host "  3. Copy the repository URL" -ForegroundColor Gray
Write-Host ""
Write-Host "Example URLs:" -ForegroundColor White
Write-Host "  Organization: https://github.com/ChainQuestLabs/blockchain-task-marketplace.git" -ForegroundColor Gray
Write-Host "  Personal:     https://github.com/YOUR_USERNAME/blockchain-task-marketplace.git" -ForegroundColor Gray
Write-Host ""

$repoUrl = Read-Host "Enter your GitHub repository URL"

if ([string]::IsNullOrWhiteSpace($repoUrl)) {
    Write-Host "[ERROR] No URL provided" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

# Check if remote already exists
$remotes = git remote
if ($remotes -contains "origin") {
    Write-Host "[INFO] Remote 'origin' already exists. Removing it..." -ForegroundColor Yellow
    git remote remove origin
}

Write-Host "[INFO] Adding remote repository..." -ForegroundColor Cyan
git remote add origin $repoUrl
Write-Host "[OK] Remote added" -ForegroundColor Green
Write-Host ""

# Verify remote
Write-Host "[STEP 7] Verifying remote..." -ForegroundColor Cyan
git remote -v
Write-Host ""

# Rename branch
Write-Host "[STEP 8] Renaming branch to 'main'..." -ForegroundColor Cyan
try {
    git branch -M main
    Write-Host "[OK] Branch ready" -ForegroundColor Green
} catch {
    Write-Host "[WARNING] Failed to rename branch (may already be main)" -ForegroundColor Yellow
}
Write-Host ""

# Push prompt
Write-Host "[STEP 9] Ready to push to GitHub" -ForegroundColor Cyan
Write-Host ""
Write-Host "When you push, you will need to authenticate:" -ForegroundColor Yellow
Write-Host "  - Use your Personal Access Token (recommended)" -ForegroundColor Gray
Write-Host "  - Or use GitHub CLI (gh auth login)" -ForegroundColor Gray
Write-Host ""
Write-Host "To generate a Personal Access Token:" -ForegroundColor White
Write-Host "  1. Go to https://github.com/settings/tokens" -ForegroundColor Gray
Write-Host "  2. Generate new token (classic)" -ForegroundColor Gray
Write-Host "  3. Select 'repo' and 'workflow' scopes" -ForegroundColor Gray
Write-Host "  4. Copy the token" -ForegroundColor Gray
Write-Host "  5. Use it as password when pushing" -ForegroundColor Gray
Write-Host ""

$pushNow = Read-Host "Push to GitHub now? (y/n)"

if ($pushNow -eq "y" -or $pushNow -eq "yes" -or $pushNow -eq "Y" -or $pushNow -eq "Yes") {
    Write-Host ""
    Write-Host "[STEP 10] Pushing to GitHub..." -ForegroundColor Cyan
    Write-Host ""
    
    try {
        git push -u origin main
        Write-Host ""
        Write-Host "[SUCCESS] Successfully pushed to GitHub!" -ForegroundColor Green
        Write-Host ""
    } catch {
        Write-Host ""
        Write-Host "[ERROR] Push failed!" -ForegroundColor Red
        Write-Host ""
        Write-Host "Common issues:" -ForegroundColor Yellow
        Write-Host "  1. Authentication failed - use Personal Access Token" -ForegroundColor Gray
        Write-Host "  2. Repository doesn't exist - create it on GitHub first" -ForegroundColor Gray
        Write-Host "  3. Wrong URL - verify with: git remote -v" -ForegroundColor Gray
        Write-Host ""
        Write-Host "Try again with: git push -u origin main" -ForegroundColor Cyan
        Write-Host ""
    }
} else {
    Write-Host ""
    Write-Host "[INFO] Not pushing now. You can push later with:" -ForegroundColor Yellow
    Write-Host "  git push -u origin main" -ForegroundColor Cyan
    Write-Host ""
}

# Next steps
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Next Steps:" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "1. Visit your repository on GitHub" -ForegroundColor White
Write-Host "2. Verify all files are there" -ForegroundColor White
Write-Host "3. Configure repository secrets (see GITHUB_PUSH_GUIDE.md)" -ForegroundColor White
Write-Host "4. Enable GitHub Actions" -ForegroundColor White
Write-Host "5. Set up branch protection rules" -ForegroundColor White
Write-Host ""
Write-Host "For detailed instructions, see: GITHUB_PUSH_GUIDE.md" -ForegroundColor Yellow
Write-Host ""

Read-Host "Press Enter to exit"
