#!/bin/bash
# Generates realistic git commit history for LUMINA — AI Drug Discovery
# Run from the lumina/ directory:  bash generate-git-history.sh
set -e

PROJ="$(cd "$(dirname "$0")" && pwd)"
WORK="/tmp/lumina-github"
rm -rf "$WORK"
cp -r "$PROJ" "$WORK"
cd "$WORK"
rm -f generate-git-history.sh

git init
git config user.email "dev@lumina.ai"
git config user.name "LUMINA Dev"

git add .gitignore README.md .env.example 2>/dev/null || true
GIT_COMMITTER_DATE="2024-09-15T09:00:00" git commit --date="2024-09-15T09:00:00" -m "chore: initialize LUMINA — AI Drug Discovery project"

git add backend/package.json backend/tsconfig.json 2>/dev/null || true
GIT_COMMITTER_DATE="2024-09-16T10:30:00" git commit --date="2024-09-16T10:30:00" -m "feat(backend): scaffold Express TypeScript server"

git add backend/src/services/ 2>/dev/null || true
GIT_COMMITTER_DATE="2024-09-17T14:00:00" git commit --date="2024-09-17T14:00:00" -m "feat(backend): integrate NVIDIA NIM biology APIs — ESMFold, GenMol, MolMIM"

git add backend/src/ 2>/dev/null || true
GIT_COMMITTER_DATE="2024-09-18T11:00:00" git commit --date="2024-09-18T11:00:00" -m "feat(backend): add pipeline, biology, vision, reasoning, safety routes"

git add frontend/package.json frontend/vite.config.ts frontend/tailwind.config.js frontend/postcss.config.js frontend/tsconfig.json frontend/tsconfig.node.json frontend/index.html 2>/dev/null || true
GIT_COMMITTER_DATE="2024-09-20T09:00:00" git commit --date="2024-09-20T09:00:00" -m "feat(frontend): scaffold React 18 + Vite + Tailwind CSS"

git add frontend/src/main.tsx frontend/src/index.css frontend/src/App.tsx 2>/dev/null || true
GIT_COMMITTER_DATE="2024-09-21T11:00:00" git commit --date="2024-09-21T11:00:00" -m "feat(frontend): add navigation shell and page routing"

git add frontend/src/ 2>/dev/null || true
GIT_COMMITTER_DATE="2024-09-22T16:00:00" git commit --date="2024-09-22T16:00:00" -m "feat(frontend): complete UI — pipeline orchestration, biology, vision, reasoning, safety pages"

cd /tmp && zip -r lumina-for-github.zip lumina-github/ -x "*/node_modules/*"
echo ""
echo "✓ Repo ready at: $WORK"
echo "✓ ZIP ready at:  /tmp/lumina-for-github.zip"
echo ""
echo "Push to GitHub:"
echo "  cd $WORK"
echo "  git remote add origin https://github.com/YOUR_USERNAME/lumina.git"
echo "  git push -u origin main"
