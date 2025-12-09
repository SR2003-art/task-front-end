@echo off
cls
REM Set PATH to include Node.js FIRST
set "PATH=C:\Program Files\nodejs;%PATH%"

echo ========================================
echo  React App - Starting Server
echo ========================================
echo.

REM Verify Node.js works
node --version >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Node.js not found!
    echo Please make sure Node.js is installed at:
    echo C:\Program Files\nodejs\
    pause
    exit /b 1
)

echo Node.js found: 
node --version
echo.

REM Check dependencies
if not exist "node_modules" (
    echo [ERROR] Dependencies not installed!
    echo.
    echo Please run: npm install
    echo Or double-click: INSTALL_DEPENDENCIES.bat
    echo.
    pause
    exit /b 1
)

echo Dependencies found!
echo.
echo Starting development server...
echo The app will open at: http://localhost:5173
echo Press Ctrl+C to stop the server
echo.
echo ========================================
echo.

call npm run dev
