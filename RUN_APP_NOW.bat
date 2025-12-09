@echo off
cls
echo ========================================
echo  Starting React App
echo ========================================
echo.

REM Add Node.js to PATH
set "PATH=%PATH%;C:\Program Files\nodejs"

REM Check if dependencies are installed
if not exist "node_modules" (
    echo [ERROR] Dependencies not installed!
    echo.
    echo Please run INSTALL_DEPENDENCIES.bat first
    echo.
    pause
    exit /b 1
)

echo ✅ Dependencies found!
echo.
echo Starting development server...
echo The app will be available at: http://localhost:5173
echo.
echo Press Ctrl+C to stop the server
echo.
echo ========================================
echo.

"C:\Program Files\nodejs\npm.cmd" run dev

