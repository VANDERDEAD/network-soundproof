@echo off
cd /d "%~dp0"

git init -b main
git config user.name "Network Soundproof Dev"
git config user.email "chbiraimane.pro@gmail.com"

git add -A
git commit -m "Phase 0: project init — monorepo structure, .gitignore, .env.example, README"

echo.
echo Depot Git initialise — premier commit Phase 0 effectue.
echo.
echo Pour connecter a GitHub :
echo   git remote add origin https://github.com/^<ton-compte^>/network-soundproof.git
echo   git push -u origin main
pause
