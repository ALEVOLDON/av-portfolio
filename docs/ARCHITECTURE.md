> **English** | [Русский](./ARCHITECTURE.ru.md)

# Project Architecture (Max 9 → Web)

This document explains the internal design of **AV // LAB**, how **Cycling '74 Max 9 / Jitter** patches map to the browser implementation, and how to extend the portfolio with new scenes.

---

## 1. Max 9 → Web Pipeline Mapping

| Stage | Cycling '74 Max 9 / Jitter | Web Implementation (`av-portfolio`) |
| :--- | :--- | :--- |
| **Geometry** | `jit.geom.shape`, `waves`, `twist`, `dimples`, `tomesh` | Real-time vertex deformation in `Three.js` (`visual-engine.js`) |
| **Instancing / Swarms** | `jit.bfg`, `jit.expr`, `jit.gl.multiple`, `jit.gl.gridshape` | `THREE.InstancedMesh` with per-instance matrices & colors |
| **Point Clouds & Particles** | `jit.geom.distribute`, `topoints`, `jit.gen` `codebox` | `THREE.Points` + `BufferAttribute` (positions, velocities, colors) |
| **GPU Video Synth** | `jit.gl.bfg`, `jit.fx.ameba`, `sobel`, `wake`, `hue` | Custom GLSL `THREE.ShaderMaterial` (domain-warped FBM + Sobel edges) |
| **Audio Synthesis** | `cycle~`, `saw~`, `lores~`, `svf~`, `tapin~`/`tapout~` | `Web Audio API` (`audio-engine.js`) |
| **Audio → 3D Link** | `peakamp~` → `scale` → `slide` | Dual `AnalyserNode` (Sub & FM) with RMS detector & exponential smoothing |

---

## 2. Visual Engine (`visual-engine.js`)

`JitterWebVisualEngine` manages a single `THREE.WebGLRenderer`, perspective camera, `OrbitControls`, 3-point + audio-reactive `PointLight` rig, and ambient starfield.

When switching presets, `applyPreset(key)` checks whether `mode`, `shape`, `gridSize`, or `hasCore` changed. If a rebuild is needed, `_clearStage()` disposes of previous geometries and materials (`geometry.dispose()` / `material.dispose()`) to prevent GPU memory leaks before calling `_buildMode()`.

### Render Modes (`mode`)

1. **`mesh`** — procedural sculpture (`icosphere`, `torus`, `sphere`, `cube`, `icosahedron`). Each frame applies 3D radial waves, crystalline dimples, and Y-axis twist to base vertices, with an optional additive wireframe shell (`wireMesh`).
2. **`kinetic`** — hybrid scene combining a central deformed icosphere with an orbiting double ring of 64 instanced cubes reacting to FM/Sub levels.
3. **`pointcloud`** — 6,000 additive points distributed across a torus surface, deformed live by waves, dimples, and twist.
4. **`swarm`** — a `gridSize × gridSize` `THREE.InstancedMesh` cube grid animated by a procedural wave/simplex field and twist. When `hasCore: true` (`jitter_swarm_03_ultimate`), a central deformed icosphere renders inside the swarm.
5. **`terrain`** — a `46×46` `PlaneGeometry` animated as an audio-reactive wireframe 3D landscape.
6. **`vsynth`** — a 16:9 videoplane driven by custom GLSL shaders (`VSYNTH_VERT` / `VSYNTH_FRAG`): domain-warped FBM, `dFdx`/`dFdy` Sobel edge highlights, cyclic palette, and subtle scanlines.
7. **`obsidian`** — glossy dark torus (`metalness: 0.92`, `roughness: 0.08`), inner glowing icosahedron, and 1,400 orbiting crystal dust points.
8. **`particles`** — real-time physics simulation of 2,400 particles orbiting 3 dynamic 3D attractors with short-range repulsion, swirl, and turbulence (Neon Triad palette).

---

## 3. Audio Engine (`audio-engine.js`)

`GenerativeAudioEngine` initializes `AudioContext` on user interaction:

- **Sequencer**: interval trigger (`tempoMs` 90–600 ms) picking notes from a D-minor/Dorian scale (`SCALE_MIDI`).
- **Voice 1 (FM Pluck)**: 2-op FM synth → `fmBus` → `fmAnalyser` + stereo ping-pong delay (`delayL: 0.33s`, `delayR: 0.495s`).
- **Voice 2 (Sub-Bass)**: sine oscillator one octave down → `subBus` → `subAnalyser`.
- **Voice 3 (Drone Pad)**: two detuned `sawtooth` oscillators (D2 + A2) → resonant `lowpass` filter modulated by a `0.09 Hz` LFO.
- **Master Bus**: `DynamicsCompressorNode` → `masterAnalyser` (64-bin FFT for the UI spectrum bar) → `destination`.

---

## 4. Internationalization (`i18n.js`)

All UI strings live in `TRANSLATIONS.ru` and `TRANSLATIONS.en` inside `i18n.js`. Elements use `data-i18n` (plain text), `data-i18n-html` (rich HTML with `<code>`/`<strong>`), or `data-i18n-label` (for `<optgroup label>`). The selected language is saved to `localStorage` under `avlab_lang`.

---

## 5. Adding a New Project

1. Place the `.maxpat` file in `patches/`.
2. Add a preset entry to `PRESETS` in `visual-engine.js` (`label`, `mode`, deformation params, colors, `tempo`).
3. Add RU and EN description strings to `i18n.js`.
4. Add an `<option>` to `#sceneSelect` and a new `<article class="card" data-category="...">` to `#cardsGrid` in `index.html`, and update the category filter counts.
5. Verify syntax with `node --check app.js i18n.js visual-engine.js audio-engine.js`.
