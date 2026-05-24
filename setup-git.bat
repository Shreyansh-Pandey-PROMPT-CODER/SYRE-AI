@echo off
REM Run this script to initialize git and prepare for GitHub upload

cd /d "%~dp0"

echo Configuring Git...
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"

echo Initializing repository...
git init
git add .
git commit -m "Initial commit: syre-ai project with secure setup"

echo Repository ready! Now run these commands:
echo.
echo 1. Create a new repository on GitHub
echo 2. Run these commands:
echo    git branch -M main
echo    git remote add origin https://github.com/YOUR_USERNAME/syre-ai.git
echo    git push -u origin main
echo.
pause
