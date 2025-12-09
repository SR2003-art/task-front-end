@echo off
cls
echo ========================================
echo  React App - Quick Run
echo ========================================
echo.

echo Step 1: Checking Node.js and npm...
where node >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Node.js is not found!
    echo Please restart your terminal and try again.
    pause
    exit /b 1
)

node --version
npm --version
echo.

echo Step 2: Installing dependencies...
if not exist "node_modules" (
    echo Installing packages... This may take 2-5 minutes...
    npm install
    if %ERRORLEVEL% NEQ 0 (
        echo [ERROR] Installation failed!
        pause
        exit /b 1
    )
) else (
    echo Dependencies already installed!
)
echo.

echo Step 3: Starting the app...
echo The app will be available at: http://localhost:5173
echo Press Ctrl+C to stop the server
echo.
echo Starting now...
echo.

npm run dev

