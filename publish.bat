@echo off
cd /d "%~dp0"

echo Shrinking images...
powershell -NoProfile -ExecutionPolicy Bypass -File ".\optimize-images.ps1"
if errorlevel 1 (echo Image step failed. & pause & exit /b 1)

echo Uploading to GitHub...
git add -A
git diff --cached --quiet || git commit -m "Publish birthday page"
if errorlevel 1 (echo Commit failed. & pause & exit /b 1)
git push -u origin main
if errorlevel 1 (echo Upload failed. & pause & exit /b 1)

echo Done. Your page will be live in a few minutes.
start https://youyty-birthday.github.io
pause
