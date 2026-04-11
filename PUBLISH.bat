@echo off
title Publish to GitHub
color 0A
cd /d "%~dp0"
echo.
echo  Pushing to GitHub Pages...
echo.
git push origin main
echo.
echo  ============================================
echo   Live at: https://shahdhruvd.github.io
echo  ============================================
echo.
pause
