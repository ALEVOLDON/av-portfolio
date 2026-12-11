---
name: add-av-project
description: >-
  Use this skill when the user wants to add a new Cycling '74 Max 9 / Jitter
  audio-visual project or .maxpat patch to the AV // LAB portfolio website.
---

# Add a New AV Project to AV // LAB

Follow this checklist to add a new Max 9 / Jitter patch cleanly while preserving the Hardware Monochrome design, bilingual i18n, GPU rendering, and automated tests.

## Steps

1. **Copy the `.maxpat` file**
   - Place the validated `.maxpat` file in `patches/<snake_case_name>.maxpat`.
   - Confirm it is valid JSON containing a top-level `patcher` object.

2. **Add a scene preset in `visual-engine.js`**
   - Add a new entry to `PRESETS` with:
     - `label`, `track` (one of the 6 keys in `TRACKS` from `audio-engine.js`), `mode` (`mesh`, `kinetic`, `pointcloud`, `swarm`, `terrain`, `vsynth`, `obsidian`, or `particles`),
     - deformation parameters (`waveFreq`, `twist`, `dimples`, `roughness`, `metalness`, `tempo`, `speed`),
     - palette (`color`, `emissive`, `wireColor`, `wireframe`).

3. **Add bilingual translations in `i18n.js`**
   - Add matching `cardDesc<ProjectName>` entries in BOTH `TRANSLATIONS.ru` and `TRANSLATIONS.en`.
   - Update category filter counts (`filterAll`, `filterGeometry`, `filterSwarm`, `filterParticles`, or `filterVideo`) in both `ru` and `en`.

4. **Update `index.html`**
   - Add `<option value="<preset_key>">` inside the matching `<optgroup>` in `#sceneSelect`.
   - Add an `<article class="card" data-category="...">` to `#cardsGrid` with:
     - sequential two-digit `.card-num`,
     - uppercase `.card-tag`,
     - a clean `1px` monochrome inline `<svg class="card-schematic" viewBox="0 0 80 80">` (no emojis or neon gradients),
     - `data-load-preset="<preset_key>"` button and `<a class="btn btn-download" href="./patches/<file>.maxpat" download>`.

5. **Update documentation & tests**
   - Document the new patch in `README.md`, `README.ru.md`, `docs/PATCHES.md`, `docs/PATCHES.ru.md`, and `.agents/MEMORY.md`.
   - Update expected counts in `tests/portfolio.test.mjs` if total preset/patch counts changed.

6. **Verify**
   - Run `npm test` and confirm all tests pass.
