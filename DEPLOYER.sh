#!/bin/bash
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# FreshTrack Landing — Déploiement automatique
# Lance : bash DEPLOYER.sh
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

set -e
cd "$(dirname "$0")"

echo ""
echo "🌿 FreshTrack Landing — Déploiement"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Prérequis
if ! command -v gh &>/dev/null; then
  echo "❌ GitHub CLI absent. Lance : brew install gh && gh auth login"
  exit 1
fi
if ! command -v vercel &>/dev/null; then
  npm install -g vercel
fi

# Git
[ ! -d ".git" ] && git init && git branch -M main
git add .
git commit -m "feat: FreshTrack landing page v1" 2>/dev/null || true

# GitHub
echo "🐙 Création du repo GitHub..."
gh repo create freshtrack-landing --public --push --source=. 2>/dev/null \
  || { git remote get-url origin &>/dev/null && git push -u origin main || true; }
echo "✅ Code sur GitHub"

# Vercel
echo "🚀 Déploiement Vercel..."
vercel --prod --yes

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "✅ Site de prospection EN LIGNE !"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
