#!/usr/bin/env bash
# Usage: ./deploy.sh <github-username> <repo-name>
# Create an EMPTY public repo named <repo-name> on github.com first (no README, no license).
set -euo pipefail
USER="${1:?github username}"; REPO="${2:-learn-sh}"
git init -q
git add .
git commit -q -m "Add learn.sh course site"
git branch -M main
git remote add origin "https://github.com/${USER}/${REPO}.git"
git push -u origin main
echo
echo "Now enable Pages: https://github.com/${USER}/${REPO}/settings/pages"
echo "Source: Deploy from a branch -> main -> / (root) -> Save"
echo "Site URL: https://${USER}.github.io/${REPO}/"
