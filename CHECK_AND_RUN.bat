@echo off
cls
echo ========================================
echo    React App - Quick Setup Checker
echo ========================================
echo.

echo Checking Node.js installation...
where node >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    echo [OK] Node.js is installed!
    node --version
    npm --version
    echo.
    goto :CHECK_DEPS
) else (
    echo [X] Node.js is NOT installed!
    echo.
    echo ========================================
    echo   INSTALLATION REQUIRED
    echo ========================================
    echo.
    echo To run this app, you need to install Node.js first.
    echo.
    echo Steps:
    echo 1. Open your web browser
    echo 2. Go to: https://nodejs.org/
    echo 3. Click the green "LTS" button to download
    echo 4. Run the downloaded file and install
    echo 5. Restart your computer
    echo 6. Run this script again
    echo.
    echo ========================================
    echo.
    pause
    start https://nodejs.org/
    exit /b 1
)

:CHECK_DEPS
echo Checking dependencies...
if not exist "node_modules" (
    echo [X] Dependencies not installed!
    echo.
    echo Installing dependencies now...
    echo This will take 2-5 minutes. Please wait...
    echo.
    npm install
    if %ERRORLEVEL% NEQ 0 (
        echo.
        echo [ERROR] Installation failed!
        pause
        exit /b 1
    )
    echo.
    echo [OK] Dependencies installed!
) else (
    echo [OK] Dependencies are installed!
)
echo.

echo ========================================
echo    Starting Development Server
echo ========================================
echo.
echo The app will open at: http://localhost:5173
echo Press Ctrl+C to stop the server
echo.
echo Starting now...
echo.

npm run dev

