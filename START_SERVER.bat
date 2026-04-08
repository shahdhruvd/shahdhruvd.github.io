@echo off
title Dhruv Shah — Resume Website Server
color 0B

echo.
echo  ============================================
echo   Dhruv Shah - Resume Website
echo   Local Server Starting...
echo  ============================================
echo.

:: Check Python is available
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo  [ERROR] Python is not installed or not in PATH.
    echo.
    echo  Please install Python from https://python.org
    echo  Make sure to check "Add Python to PATH" during install.
    echo.
    pause
    exit /b
)

:: Get the directory where this script lives
cd /d "%~dp0"

echo  Starting server at: http://localhost:8080
echo.
echo  Your website will open automatically in your browser.
echo  Press Ctrl+C in this window to stop the server.
echo.

:: Open browser after short delay
start "" /B cmd /C "timeout /t 2 >nul && start http://localhost:8080"

:: Start Python HTTP server
python -m http.server 8080
