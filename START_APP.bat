@echo off
cls
echo ========================================
echo  React App - Starting...
echo ========================================
echo.

REM CRITICAL: Set Node.js path FIRST before system PATH
set "PATH=C:\Program Files\nodejs;%PATH%"

REM Verify Node.js is accessible
where node >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Node.js not found!
    echo Expected location: C:\Program Files\nodejs\node.exe
    echo.
    echo Please check if Node.js is installed.
    pause
    exit /b 1
)

echo Node.js: 
node --version
echo.

echo npm:
npm --version
echo.

REM Check if dependencies exist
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
    echo Dependencies installed!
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
echo ========================================
echo.

REM Use call so batch file waits
call npm run dev

