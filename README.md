# Investment Knowledge Base Portal

A browser and mobile-friendly investing knowledge base portal covering key investment concepts, formula calculators, glossary definitions, analyst alpha framing, book-driven mental models, and randomized quizzes.

Live site, once GitHub Pages is enabled and the workflow has run:

<https://joshuai-888.github.io/investment-kb-portal/>

## What is included

- Responsive single-page investment learning portal.
- Concept cards with plain-English and ELI10 explanations.
- Formula section with worked examples and analyst significance.
- Clickable glossary with acronyms, formula symbols, definitions, explanations, and source links.
- Randomized quiz/test engine.
- Analyst Alpha Playbook showing how the concepts can support investment research and portfolio decision-making.
- Progressive Web App metadata and a service worker for a more app-like mobile experience.

## Repository structure

```text
/
  index.html
  manifest.json
  service-worker.js
  .nojekyll
  assets/
    preview.png
    icon-192.svg
    icon-512.svg
  docs/
    publishing-guide.md
    source-control-workflow.md
    content-governance.md
  .github/
    workflows/
      pages.yml
```

## Source control model

Use feature branches and pull requests. Do not commit directly to `main` unless you are doing a deliberate emergency fix.

Recommended branch names:

```text
feature/initial-portal-publish
feature/mobile-layout-fixes
feature/glossary-source-links
feature/quiz-improvements
```

Recommended commit style:

```text
feat: publish initial investment knowledge portal
fix: improve mobile layout scaling
docs: add publishing guide
feat: add glossary source links
```

## First-time setup

This repo was prepared to publish through GitHub Pages using GitHub Actions. After pushing the files, go to:

```text
Settings → Pages → Build and deployment → Source → GitHub Actions
```

Then merge to `main` or manually run the `Deploy static portal to GitHub Pages` workflow.

## Quality bar

This portal is a learning aid, not investment advice. Market examples should be reviewed periodically because stale numbers create false confidence.
