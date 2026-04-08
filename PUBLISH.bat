@echo off
title Publish Resume Website to GitHub
color 0A

echo.
echo  ============================================
echo   Publishing your resume to GitHub Pages...
echo  ============================================
echo.

:: Go to the folder this script lives in
cd /d "%~dp0"

:: Check if git is installed
git --version >nul 2>&1
if %errorlevel% neq 0 (
    echo  [ERROR] Git is not installed.
    echo.
    echo  Download from: https://git-scm.com/download/win
    echo  Install with default options, then run this script again.
    echo.
    pause
    exit /b
)

:: Check if this folder is a git repo already
git rev-parse --git-dir >nul 2>&1
if %errorlevel% neq 0 (
    echo  [ERROR] This folder is not linked to GitHub yet.
    echo.
    echo  Please follow the one-time setup in SETUP_GITHUB.txt first.
    echo.
    pause
    exit /b
)

:: Stage all changes
echo  Step 1/3 - Staging changes...
git add .

:: Commit with timestamp
for /f "tokens=1-3 delims=/ " %%a in ('date /t') do set DATE=%%a-%%b-%%c
for /f "tokens=1-2 delims=: " %%a in ('time /t') do set TIME=%%a:%%b
git commit -m "Resume update - %DATE% %TIME%"

:: Push to GitHub
echo  Step 2/3 - Pushing to GitHub...
git push origin main

if %errorlevel% neq 0 (
    :: Try 'master' branch if 'main' fails
    git push origin master
)

echo.
echo  ============================================
echo   SUCCESS! Your website is now live at:
echo   https://shahdhruvd.github.io
echo  ============================================
echo.
pause
