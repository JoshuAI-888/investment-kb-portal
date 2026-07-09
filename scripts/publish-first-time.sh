#!/usr/bin/env bash
set -euo pipefail

REPO_URL="https://github.com/JoshuAI-888/investment-kb-portal.git"
FEATURE_BRANCH="feature/initial-portal-publish"

# This script is designed for a brand-new empty GitHub repo.
# It first creates a minimal main history using README.md, then adds the portal through a feature branch.

if [ -d .git ]; then
  echo "This folder already has a .git directory. Stop and use the manual commands instead."
  exit 1
fi

git init -b main
git remote add origin "$REPO_URL"

# Bootstrap main so the repo has a real base branch for pull requests.
git add README.md
git commit -m "chore: bootstrap repository with readme"
git push -u origin main

# Add the portal through a feature branch and PR.
git checkout -b "$FEATURE_BRANCH"
git add .
git commit -m "feat: publish initial investment knowledge portal"
git push -u origin "$FEATURE_BRANCH"

echo "Create a PR from $FEATURE_BRANCH to main:"
echo "https://github.com/JoshuAI-888/investment-kb-portal/compare/main...$FEATURE_BRANCH?expand=1"
