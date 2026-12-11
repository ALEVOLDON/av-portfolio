---
name: deploy-portfolio
description: >-
  Use this skill when the user wants to build, preview, or deploy the AV // LAB
  portfolio to GitHub Pages, Vercel, or Netlify.
---

# Build & Deploy AV // LAB Portfolio

## Pre-Deployment Verification

1. Run the full automated test suite (validates JS syntax, i18n, presets, 15 `.maxpat` files, doc links, and Vite production build):
   ```bash
   npm test
   ```
2. Preview the production bundle locally:
   ```bash
   npm run preview
   ```
3. Verify `dist/` contains:
   - `dist/index.html` (with CDN `importmap` stripped by `vite.config.js`),
   - `dist/assets/*.js` and `dist/assets/*.css` (local bundled Three.js + styles),
   - `dist/patches/*.maxpat` (all 15 Max 9 patches),
   - `dist/rnbo/` (RNBO drop-in folder).

## Deployment Targets

### Vercel (Recommended)
- Framework Preset: **Vite**
- Build Command: `npm run build`
- Output Directory: `dist`

### Netlify
- Build Command: `npm run build`
- Publish Directory: `dist`

### GitHub Pages
- Either deploy the `dist/` artifact via GitHub Actions (`actions/upload-pages-artifact`), **or** serve directly from `main` root (works thanks to the fallback `importmap` in `index.html`).
