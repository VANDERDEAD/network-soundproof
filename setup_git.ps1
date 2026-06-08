# Supprimer le .git corrompu et reinitialiser proprement
Set-Location $PSScriptRoot

if (Test-Path ".git") {
    Write-Host "Suppression du .git corrompu..." -ForegroundColor Yellow
    Remove-Item -Recurse -Force ".git"
}

git init -b main
git config user.name "Network Soundproof Dev"
git config user.email "chbiraimane.pro@gmail.com"
git add -A
git commit -m "Phase 0: project init - monorepo structure, .gitignore, .env.example, README"

Write-Host ""
Write-Host "Depot Git initialise - Phase 0 commitee !" -ForegroundColor Green
Write-Host ""
Write-Host "Pour connecter a GitHub :" -ForegroundColor Cyan
Write-Host "  git remote add origin https://github.com/<ton-compte>/network-soundproof.git"
Write-Host "  git push -u origin main"
