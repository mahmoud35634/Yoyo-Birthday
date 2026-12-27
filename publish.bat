@echo off
cd /d "%~dp0"
set "WORK=%TEMP%\youyty-site-%RANDOM%%RANDOM%"

echo Shrinking images...
powershell -NoProfile -ExecutionPolicy Bypass -File ".\optimize-images.ps1"
if errorlevel 1 (echo Image step failed. & pause & exit /b 1)

echo Downloading the site repo...
git clone https://github.com/mahmoud35634/Yoyo-Birthday.git "%WORK%"
if errorlevel 1 (echo Download failed. & pause & exit /b 1)

echo Copying files into Youyty_Birthday...
robocopy "%CD%" "%WORK%\Youyty_Birthday" /E /XD .git .vscode /XF publish.bat optimize-images.ps1
if errorlevel 8 (echo Copy failed. & pause & exit /b 1)

echo Uploading to GitHub...
cd /d "%WORK%"
git add -A Youyty_Birthday
git diff --cached --quiet || git commit -m "Publish birthday page"
if errorlevel 1 (echo Commit failed. & pause & exit /b 1)
git push origin HEAD:main
if errorlevel 1 (echo Upload failed. & pause & exit /b 1)

echo Done. Your page will be live in a few minutes.
start https://mahmoud35634.github.io/Yoyo-Birthday/
pause
