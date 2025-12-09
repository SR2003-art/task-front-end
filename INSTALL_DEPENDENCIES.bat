@echo off
cls
echo ========================================
echo  Installing Dependencies
echo ========================================
echo.

REM Add Node.js to PATH
set "PATH=%PATH%;C:\Program Files\nodejs"

echo Using npm from: C:\Program Files\nodejs\
echo.

if not exist "node_modules" (
    echo Installing dependencies...
    echo This will take 2-5 minutes...
    echo.
    "C:\Program Files\nodejs\npm.cmd" install
    if %ERRORLEVEL% EQU 0 (
        echo.
        echo ========================================
        echo  ✅ Installation Complete!
        echo ========================================
        echo.
        echo To run the app, execute:
        echo   RUN_APP_NOW.bat
        echo.
    ) else (
        echo.
        echo ========================================
        echo  ❌ Installation Failed
        echo ========================================
        echo.
        echo Possible causes:
        echo - Network connectivity issues
        echo - Firewall blocking npm
        echo - Proxy settings needed
        echo.
        echo Please check your internet connection and try again.
        echo.
    )
) else (
    echo ✅ Dependencies already installed!
    echo.
    echo To run the app, execute:
    echo   RUN_APP_NOW.bat
    echo.
)

pause

