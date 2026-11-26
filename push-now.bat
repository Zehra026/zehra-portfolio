@echo off
cd /d "c:\Users\HP\Downloads\ZEHRA PORTFOILIO WEBSITE\ZEHRA PORTFOILIO WEBSITE"
echo ========================================================
echo    Pushing Shan-e-Zehra Portfolio to GitHub
echo ========================================================
echo.
"C:\Users\HP\AppData\Local\Programs\MinGit\cmd\git.exe" remote remove origin 2>nul
"C:\Users\HP\AppData\Local\Programs\MinGit\cmd\git.exe" remote add origin https://github.com/Zehra026/zehra-portfolio.git
"C:\Users\HP\AppData\Local\Programs\MinGit\cmd\git.exe" branch -M main
"C:\Users\HP\AppData\Local\Programs\MinGit\cmd\git.exe" push -u origin main
echo.
echo ========================================================
pause