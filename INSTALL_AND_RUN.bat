@echo off
echo ========================================
echo React Translator App - Installation
echo ========================================
echo.

echo Step 1: Checking Node.js installation...
where node >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Node.js is not installed!
    echo.
    echo Please install Node.js from: https://nodejs.org/
    echo After installation, restart this script.
    pause
    exit /b 1
)

echo Node.js found!
node --version
echo.

echo Step 2: Checking npm installation...
where npm >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: npm is not installed!
    echo Please install Node.js which includes npm.
    pause
    exit /b 1
)

echo npm found!
npm --version
echo.

echo Step 3: Installing dependencies...
echo This may take a few minutes...
echo.
npm install

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ERROR: Installation failed!
    pause
    exit /b 1
)

echo.
echo ========================================
echo Installation Complete!
echo ========================================
echo.
echo To start the development server, run:
echo   npm run dev
echo.
echo Or double-click RUN_APP.bat
echo.
pause


