@echo off
cls
echo ========================================
echo  Fixing npm and Running React App
echo ========================================
echo.

REM Add Node.js to PATH for this session
set "PATH=%PATH%;C:\Program Files\nodejs"

echo Checking Node.js installation...
where node >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Node.js not found!
    echo Please make sure Node.js is installed at: C:\Program Files\nodejs\
    pause
    exit /b 1
)

echo [OK] Node.js found!
node --version

echo.
echo Checking npm...
"C:\Program Files\nodejs\npm.cmd" --version
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] npm not found!
    pause
    exit /b 1
)
echo [OK] npm found!

echo.
echo ========================================
echo  Installing Dependencies
echo ========================================
echo This may take 2-5 minutes. Please wait...
echo.

if not exist "node_modules" (
    "C:\Program Files\nodejs\npm.cmd" install
    if %ERRORLEVEL% NEQ 0 (
        echo.
        echo [ERROR] Installation failed!
        echo This might be due to network issues.
        echo Please check your internet connection and try again.
        pause
        exit /b 1
    )
) else (
    echo Dependencies already installed!
)

echo.
echo ========================================
echo  Starting Development Server
echo ========================================
echo.
echo The app will be available at: http://localhost:5173
echo Press Ctrl+C to stop the server
echo.
echo Starting now...
echo.

"C:\Program Files\nodejs\npm.cmd" run dev

