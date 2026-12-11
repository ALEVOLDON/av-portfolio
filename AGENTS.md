---
description: Core workspace rules, design constraints, and verification protocol for AV // LAB Portfolio.
---

# AV // LAB — Workspace Rules (`AGENTS.md`)

## 1. Aesthetic & UI Constraints (Hardware Monochrome)
- Follow the **Hardware Monochrome** design language (inspired by Teenage Engineering / Max 9 Inspector / Braun):
  - Matte dark obsidian background (`#09090b`), surface (`#0e0e11`), crisp `1px` hairlines (`rgba(255, 255, 255, 0.10)`), bone white (`#f4f4f5`), and warm titanium (`#d6d3cd`).
  - Sharp `2px` architectural corners (`--radius: 2px`).
- **STRICTLY FORBIDDEN in UI**:
  - Do NOT use cyan/purple/magenta neon gradients on headings, buttons, equalizer bars, or card backgrounds.
  - Do NOT use Unicode emojis (`🖱`, `◇`, `⛰`, `⬇`, etc.) in the UI — use crisp monospace typography or `1px` monochrome inline SVGs.
  - Keep the 3D WebGL canvas as the ONLY source of rich color and glow on the page.

## 2. Dual-Mode Serving Compatibility
- The site MUST work both via **Vite** (`npm run dev` / `npm run build`) AND via **direct static servers** (`python -m http.server`, VS Code Live Server).
- **NEVER delete** the fallback `<script type="importmap">` in `index.html`. `vite.config.js` strips it automatically during `npm run build` so `dist/` bundles Three.js locally with zero CDN dependency.

## 3. WebGL / GLSL & Audio Rules
- Keep vertex deformation (`waves`, `twist`, `dimples`) on the **GPU** (`onBeforeCompile` / `ShaderMaterial`) — never reintroduce per-frame CPU `computeVertexNormals()` loops on high-poly meshes.
- Always use `mergeVertices()` for `IcosahedronGeometry` to prevent seam tearing.
- Keep `UnrealBloomPass` enabled by default on desktop (`> 860px`) and disabled by default on mobile (`<= 860px`).
- Keep `audio-engine.js` analysers at `fftSize >= 1024` with frame-rate-independent smoothing so visuals never flicker.

## 4. Bilingual i18n Requirement
- Every visible UI string and `aria-label` in `index.html` must have matching `ru` and `en` entries in `i18n.js`.
- Documentation in `README.md` and `docs/` must remain paired (`*.md` EN + `*.ru.md` RU) with top cross-links.

## 5. Memory & Verification
- Read [.agents/MEMORY.md](./.agents/MEMORY.md) for architectural decisions, scene inventory, and known gotchas.
- Always run `npm test` after code, HTML, i18n, or config changes before reporting completion.
