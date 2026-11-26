@echo off
setlocal enabledelayedexpansion
title Shan-e-Zehra Portfolio - GitHub Auto Uploader

echo ======================================================================
echo           Shan-e-Zehra Portfolio - GitHub Auto Uploader
echo ======================================================================
echo.

set "GIT_CMD=C:\Users\HP\AppData\Local\Programs\MinGit\cmd\git.exe"
if not exist "%GIT_CMD%" set "GIT_CMD=git"

set "GH_CMD=C:\Program Files\GitHub CLI\gh.exe"
if not exist "%GH_CMD%" set "GH_CMD=C:\Users\HP\AppData\Local\Programs\gh-cli\bin\gh.exe"
if not exist "%GH_CMD%" set "GH_CMD=gh"

echo [1/3] Checking Git Status...
"%GIT_CMD%" status --short
echo.

echo Choose how you want to upload to GitHub:
echo.
echo   [1] Auto-Create Repository on my GitHub and Push (Recommended)
echo   [2] Push to an existing GitHub Repository URL
echo.
set /p CHOICE="Enter choice (1 or 2): "

if "%CHOICE%"=="1" (
    echo.
    echo Logging in to GitHub via browser (if needed)...
    "%GH_CMD%" auth login --web -h github.com
    echo.
    echo Creating GitHub repository 'zehra-portfolio' and pushing code...
    "%GH_CMD%" repo create zehra-portfolio --public --source=. --remote=origin --push
    echo.
    echo ======================================================================
    echo Repository created and code uploaded successfully!
    echo.
    echo To activate your live website on GitHub Pages:
    echo 1. Open your repo on GitHub: Settings -^> Pages
    echo 2. Under 'Build and deployment' -^> Source, choose 'GitHub Actions'
    echo 3. Within 1-2 minutes, your website will be live at:
    echo    https://<YOUR-USERNAME>.github.io/zehra-portfolio/
    echo ======================================================================
    pause
    exit /b
)

if "%CHOICE%"=="2" (
    echo.
    set /p REPO_URL="Enter your GitHub Repository URL (e.g. https://github.com/USER/zehra-portfolio.git): "
    if "!REPO_URL!"=="" (
        echo Error: URL cannot be empty!
        pause
        exit /b
    )
    "%GIT_CMD%" remote remove origin 2>nul
    "%GIT_CMD%" remote add origin !REPO_URL!
    "%GIT_CMD%" branch -M main
    echo Pushing to GitHub...
    "%GIT_CMD%" push -u origin main
    echo.
    echo ======================================================================
    echo Pushed successfully to GitHub!
    echo ======================================================================
    pause
    exit /b
)

echo Invalid choice.
pause
