# Manual Push Commands

Your GitHub repo is empty, so there is no real base commit for a pull request yet. Do not start by trying to PR into an empty `main`. First bootstrap `main`, then push the portal through a feature branch.

Run these commands from the root of this extracted folder.

## 1. Bootstrap `main` with README only

```bash
git init -b main
git remote add origin https://github.com/JoshuAI-888/investment-kb-portal.git
git add README.md
git commit -m "chore: bootstrap repository with readme"
git push -u origin main
```

## 2. Add the portal through a feature branch

```bash
git checkout -b feature/initial-portal-publish
git add .
git commit -m "feat: publish initial investment knowledge portal"
git push -u origin feature/initial-portal-publish
```

## 3. Create the pull request

Open this URL:

```text
https://github.com/JoshuAI-888/investment-kb-portal/compare/main...feature/initial-portal-publish?expand=1
```

Or use GitHub CLI if installed:

```bash
gh pr create \
  --base main \
  --head feature/initial-portal-publish \
  --title "feat: publish initial investment knowledge portal" \
  --body "Publishes the initial static investment knowledge base portal with GitHub Pages workflow, PWA metadata, docs, glossary/source-control governance, and mobile-ready HTML."
```

## 4. Enable GitHub Pages

After merging the PR, configure GitHub Pages:

```text
Settings → Pages → Build and deployment → Source → GitHub Actions
```

Then run or wait for the `Deploy static portal to GitHub Pages` workflow.

Expected URL after successful deployment:

```text
https://joshuai-888.github.io/investment-kb-portal/
```
