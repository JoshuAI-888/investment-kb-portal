# Publishing Guide

## Recommended deployment model

Use GitHub Pages with GitHub Actions. The workflow in `.github/workflows/pages.yml` deploys the repository root as a static site whenever changes are pushed to `main`.

## First-time GitHub Pages configuration

1. Open the repository on GitHub.
2. Go to `Settings`.
3. Go to `Pages`.
4. Under `Build and deployment`, set `Source` to `GitHub Actions`.
5. Push or merge changes into `main`.
6. Open the `Actions` tab and confirm the Pages workflow completes successfully.

Expected live URL:

```text
https://joshuai-888.github.io/investment-kb-portal/
```

## Why not share the raw HTML file?

Raw HTML sent over iMessage or WhatsApp is treated as a file attachment, not as a trusted web application. For reliable sharing, publish the site and share the HTTPS URL.

## Link preview support

The `index.html` file includes Open Graph and Twitter card metadata. Messaging apps can use this metadata to generate preview cards, provided the site and preview image are publicly reachable.

## Mobile/PWA support

The portal includes:

- `manifest.json` for installability metadata.
- `service-worker.js` for caching/offline support.
- mobile viewport and safe-area handling inside `index.html`.

## Common failure modes

| Problem | Likely cause | Fix |
|---|---|---|
| 404 after deployment | Pages source not set or workflow failed | Check Settings → Pages and Actions logs |
| Link preview missing | Preview image not publicly reachable yet | Wait for deployment, then reshare the URL |
| Old version still showing | Browser/service-worker cache | Hard refresh or increment `CACHE_NAME` in `service-worker.js` |
| Workflow fails on Pages permission | Pages source not set to GitHub Actions | Change Pages source in repository settings |
| Mobile layout looks wrong | Old cached HTML | Clear browser cache or update service worker cache version |
