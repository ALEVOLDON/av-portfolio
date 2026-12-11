# Project Memory — AV // LAB (`av-portfolio`)

Persistent architectural context, design decisions, and lessons learned across sessions.

---

## Architecture Snapshot
- **Stack**: Vanilla HTML/CSS + ES Modules + **Three.js** (local via **Vite 6**) + **Web Audio API** + optional **Cycling '74 RNBO (WASM)** drop-in (`rnbo/`).
- **Zero-framework policy**: No React/Vue/Tailwind — keeps the bundle fast and centered on the live WebGL stage.
- **Dual-mode loading**: `index.html` keeps a CDN `<script type="importmap">` fallback for static servers; `vite.config.js` strips it during `npm run build` and copies `patches/` + `rnbo/` into `dist/`.

## Visual Engine (`visual-engine.js`)
- **8 render modes**: `mesh`, `kinetic`, `pointcloud` (24k GPU points), `swarm` (`InstancedMesh`), `terrain` (64×64 GPU wireframe), `vsynth` (GLSL domain-warped FBM + Sobel), `obsidian` (torus + inner icosahedron + crystal dust), `particles` (2,800 particles orbiting 3 continuous-force attractors).
- **16 presets**: `00 Zen Porcelain` + `01`–`15` portfolio patches (`PRESETS`).
- **Post-processing**: `EffectComposer` + `RenderPass` + `UnrealBloomPass` + `OutputPass` (desktop ON by default, mobile OFF by default, toggleable via `#chkBloom`).

## Audio Engine (`audio-engine.js` & `rnbo-loader.js`)
- **6 generative tracks**: `crystal_fm` (D Dorian), `kinetic_arp` (C Minor, based on `build_kinetic_av.py`), `obsidian_dub` (F Minor), `liquid_ambient` (A Minor), `cosmic_particles` (E Lydian), `cyber_glitch` (D Phrygian).
- **RNBO WASM**: Drop `patch.export.json` into `rnbo/` to run compiled Max 9 `rnbo~` DSP routed through `subBus` / `fmBus` / `SCOPE~`.

## Key Decisions & Gotchas
1. **Why models jittered previously**:
   - `IcosahedronGeometry` in Three.js is **non-indexed** (flat face normals per triangle), causing polygons to tear apart when displaced along `baseNormals`. Fixed via `mergeVertices()` + smooth radial vectors + GPU GLSL vertex shaders.
   - `AnalyserNode.fftSize = 256` (~5.3 ms) was shorter than a single 55 Hz sub-bass cycle (~18 ms), causing RMS phase-aliasing flicker. Fixed with `fftSize = 1024` + two-stage frame-rate-independent smoothing.
   - `Particle Field` had a hard step discontinuity (`d2 < 0.16 ? -1.4 : 1.0`). Replaced with smooth `1.0 - 0.24 / d2`.
2. **Mobile layout (`<= 860px`)**:
   - `INSPECTOR` starts collapsed on mobile (`setDockCollapsed(true)`) so hero copy and 3D sculpture are never covered.
   - Portrait camera pulls back to `z = 5.2` and shifts `sculptureGroup.position.y = -0.35`.
3. **PowerShell 5.1 note**:
   - Use `npx vite --port 5173` instead of `npm run dev -- --port 5173` when passing CLI flags in Windows PowerShell 5.1.
4. **Source Max patches origin**:
   - Imported from `C:\Users\alevo\Desktop\jitter-geom-av` (11 additional projects + 4 core presets = 15 `.maxpat` files in `patches/`). `jitter-knowledge-base` was intentionally excluded (RAG docs, not an AV artwork).
