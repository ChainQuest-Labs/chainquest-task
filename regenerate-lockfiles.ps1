#!/usr/bin/env pwsh
# Regenerate package-lock.json files for Node 24

Write-Host "Regenerating package-lock.json files for Node 24..." -ForegroundColor Cyan
Write-Host ""

# Step 1: Remove old package-lock.json files
Write-Host "[1/7] Removing old package-lock.json files..." -ForegroundColor Yellow
if (Test-Path "package-lock.json") { Remove-Item "package-lock.json" -Force }
if (Test-Path "backend\package-lock.json") { Remove-Item "backend\package-lock.json" -Force }
if (Test-Path "frontend\package-lock.json") { Remove-Item "frontend\package-lock.json" -Force }
Write-Host "Done!" -ForegroundColor Green
Write-Host ""

# Step 2: Clean node_modules
Write-Host "[2/7] Cleaning node_modules..." -ForegroundColor Yellow
if (Test-Path "node_modules") { Remove-Item "node_modules" -Recurse -Force }
if (Test-Path "backend\node_modules") { Remove-Item "backend\node_modules" -Recurse -Force }
if (Test-Path "frontend\node_modules") { Remove-Item "frontend\node_modules" -Recurse -Force }
Write-Host "Done!" -ForegroundColor Green
Write-Host ""

# Step 3: Install root dependencies
Write-Host "[3/7] Installing root dependencies..." -ForegroundColor Yellow
npm install
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Failed to install root dependencies" -ForegroundColor Red
    exit $LASTEXITCODE
}
Write-Host "Done!" -ForegroundColor Green
Write-Host ""

# Step 4: Install backend dependencies
Write-Host "[4/7] Installing backend dependencies..." -ForegroundColor Yellow
Push-Location backend
npm install
$backendResult = $LASTEXITCODE
Pop-Location
if ($backendResult -ne 0) {
    Write-Host "ERROR: Failed to install backend dependencies" -ForegroundColor Red
    exit $backendResult
}
Write-Host "Done!" -ForegroundColor Green
Write-Host ""

# Step 5: Install frontend dependencies
Write-Host "[5/7] Installing frontend dependencies..." -ForegroundColor Yellow
Push-Location frontend
npm install
$frontendResult = $LASTEXITCODE
Pop-Location
if ($frontendResult -ne 0) {
    Write-Host "ERROR: Failed to install frontend dependencies" -ForegroundColor Red
    exit $frontendResult
}
Write-Host "Done!" -ForegroundColor Green
Write-Host ""

# Step 6: Verify package-lock.json files were created
Write-Host "[6/7] Verifying package-lock.json files were created..." -ForegroundColor Yellow
$allGood = $true
if (-not (Test-Path "package-lock.json")) {
    Write-Host "ERROR: Root package-lock.json not found!" -ForegroundColor Red
    $allGood = $false
}
if (-not (Test-Path "backend\package-lock.json")) {
    Write-Host "ERROR: Backend package-lock.json not found!" -ForegroundColor Red
    $allGood = $false
}
if (-not (Test-Path "frontend\package-lock.json")) {
    Write-Host "ERROR: Frontend package-lock.json not found!" -ForegroundColor Red
    $allGood = $false
}
if ($allGood) {
    Write-Host "All package-lock.json files created successfully!" -ForegroundColor Green
} else {
    exit 1
}
Write-Host ""

# Step 7: Complete
Write-Host "[7/7] Complete! All package-lock.json files have been regenerated for Node 24." -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "1. Review the changes with: git status"
Write-Host "2. Commit the changes with: git add . ; git commit -m 'chore: Upgrade to Node 24 and regenerate lockfiles'"
Write-Host "3. Push to GitHub with: git push"
Write-Host ""
