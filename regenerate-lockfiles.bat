@echo off
echo Regenerating package-lock.json files for Node 24...
echo.

echo [1/7] Removing old package-lock.json files...
if exist package-lock.json del /f /q package-lock.json
if exist backend\package-lock.json del /f /q backend\package-lock.json
if exist frontend\package-lock.json del /f /q frontend\package-lock.json
echo Done!
echo.

echo [2/7] Cleaning node_modules...
if exist node_modules rmdir /s /q node_modules
if exist backend\node_modules rmdir /s /q backend\node_modules
if exist frontend\node_modules rmdir /s /q frontend\node_modules
echo Done!
echo.

echo [3/7] Installing root dependencies...
call npm install
if %errorlevel% neq 0 (
    echo ERROR: Failed to install root dependencies
    exit /b %errorlevel%
)
echo Done!
echo.

echo [4/7] Installing backend dependencies...
cd backend
call npm install
if %errorlevel% neq 0 (
    echo ERROR: Failed to install backend dependencies
    exit /b %errorlevel%
)
cd ..
echo Done!
echo.

echo [5/7] Installing frontend dependencies...
cd frontend
call npm install
if %errorlevel% neq 0 (
    echo ERROR: Failed to install frontend dependencies
    exit /b %errorlevel%
)
cd ..
echo Done!
echo.

echo [6/7] Verifying package-lock.json files were created...
if not exist package-lock.json (
    echo ERROR: Root package-lock.json not found!
    exit /b 1
)
if not exist backend\package-lock.json (
    echo ERROR: Backend package-lock.json not found!
    exit /b 1
)
if not exist frontend\package-lock.json (
    echo ERROR: Frontend package-lock.json not found!
    exit /b 1
)
echo All package-lock.json files created successfully!
echo.

echo [7/7] Complete! All package-lock.json files have been regenerated for Node 24.
echo.
echo Next steps:
echo 1. Review the changes with: git status
echo 2. Commit the changes with: git add . ^& git commit -m "chore: Upgrade to Node 24 and regenerate lockfiles"
echo 3. Push to GitHub with: git push
echo.
pause
