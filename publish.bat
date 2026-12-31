@echo off
cd /d "%~dp0"
where git >nul 2>nul || (echo Git is not installed. Get it from git-scm.com & pause & exit /b 1)
if not exist .git (
  git init
  git remote add origin https://github.com/KhajaUpi/NexaForge.git
)
git branch -M main 2>nul
> version.js echo window.SITE_VERSION='%date% %time:~0,5%';
git add index.html firebase-config.js firestore.rules version.js publish.bat
git commit -m "Site update %date% %time:~0,5%" || goto failed
git branch -M main
git ls-remote --exit-code --heads origin main >nul 2>nul && (git pull --rebase origin main || goto failed)
git push -u origin main || goto failed
echo.
echo Done. The site updates in a few minutes: https://khajaupi.github.io/NexaForge/
pause
exit /b 0
:failed
echo.
echo Publish failed. Copy the message above and send it to me.
pause
exit /b 1
