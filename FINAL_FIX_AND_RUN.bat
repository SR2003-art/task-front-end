@echo off
cls
echo ========================================
echo  React App - Complete Setup and Run
echo ========================================
echo.

REM Add Node.js to PATH FIRST (before other paths)
set "PATH=C:\Program Files\nodejs;%PATH%"

echo [Step 1/3] Checking Node.js...
where node >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Node.js not found!
    pause
    exit /b 1
)
echo [OK] Node.js found!
node --version
echo.

echo [Step 2/3] Installing/Checking dependencies...
if not exist "node_modules" (
    echo Installing dependencies... This may take 2-5 minutes...
    echo.
    call npm install
    if %ERRORLEVEL% NEQ 0 (
        echo.
        echo [ERROR] Installation failed!
        echo Check your internet connection and try again.
        pause
        exit /b 1
    )
    echo.
    echo [OK] Dependencies installed!
) else (
    echo [OK] Dependencies already installed!
)
echo.

echo [Step 3/3] Starting development server...
echo.
echo ========================================
echo  App will open at: http://localhost:5173
echo  Press Ctrl+C to stop the server
echo ========================================
echo.
echo Starting now...
echo.

call npm run dev

