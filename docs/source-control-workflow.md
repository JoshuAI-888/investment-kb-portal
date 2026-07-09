# Source Control Workflow

## Branching

Use this model:

```text
main                  stable, published version
feature/*             new functionality or content changes
fix/*                 bug fixes
docs/*                documentation-only changes
```

## Pull request checklist

Before merging a portal change, check:

- Does the portal load in desktop Chrome/Safari?
- Does it load on mobile portrait?
- Does it load on mobile landscape?
- Does the glossary expand/collapse correctly?
- Does the quiz randomize and score correctly?
- Do formulas wrap rather than overflow?
- Are any market examples date-stamped or reviewed for staleness?
- Are new terms included in the glossary?
- Are acronyms expanded on first use?
- Are source links credible and still reachable?

## Release discipline

Tag meaningful stable versions:

```bash
git tag -a v1.0.0 -m "Initial investment KB portal release"
git push origin v1.0.0
```

## Rollback

If a deployment is broken, revert the merge commit on `main` and push. The Pages workflow will redeploy the previous working version.

```bash
git checkout main
git pull
git revert <bad-merge-commit-sha>
git push origin main
```
