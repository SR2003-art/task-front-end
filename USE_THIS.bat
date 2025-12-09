@echo off
REM This is the MAIN file to run your app - Just double-click this!

REM Set PATH to include Node.js FIRST (before system PATH)
set "PATH=C:\Program Files\nodejs;%PATH%"

REM Verify Node.js is accessible
where node >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Node.js not found in PATH!
    echo Trying to add it...
    set "PATH=%PATH%;C:\Program Files\nodejs"
)

echo ========================================
echo  React App - Starting...
echo ========================================
echo.
echo Node.js version:
node --version
echo.
echo npm version:
npm --version
echo.

REM Check if node_modules exists, if not install
if not exist "node_modules" (
    echo Installing dependencies first...
    echo This may take 2-5 minutes...
    echo.
    call npm install
    if %ERRORLEVEL% NEQ 0 (
        echo.
        echo [ERROR] Installation failed!
        pause
        exit /b 1
    )
    echo.
    echo [OK] Dependencies installed!
    echo.
)

echo ========================================
echo  Starting Development Server
echo ========================================
echo.
echo Your app will be available at:
echo   http://localhost:5173
echo.
echo Press Ctrl+C to stop the server
echo.
echo Starting now...
echo.

call npm run dev

