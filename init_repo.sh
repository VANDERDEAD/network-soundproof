#!/usr/bin/env bash
# ─────────────────────────────────────────────────────────────────────
# Phase 0 — Initialisation du dépôt Git
# Exécuter UNE SEULE FOIS depuis le dossier network-soundproof :
#   bash init_repo.sh
# ─────────────────────────────────────────────────────────────────────

set -e

git init -b main
git config user.name "Network Soundproof Dev"
git config user.email "chbiraimane.pro@gmail.com"

git add -A
git commit -m "Phase 0: project init — monorepo structure, .gitignore, .env.example, README"

echo ""
echo "Dépôt Git initialisé — premier commit Phase 0 effectué."
echo ""
echo "Pour connecter à GitHub :"
echo "  git remote add origin https://github.com/<ton-compte>/network-soundproof.git"
echo "  git push -u origin main"
