> **English** | [Русский](./README.ru.md)

# AV // LAB — Interactive Audio-Visual Portfolio

[![Live Demo](https://img.shields.io/badge/Live_Demo-GitHub_Pages-f4f4f5?style=flat-square&logo=github)](https://alevoldon.github.io/av-portfolio/)

![AV // LAB — Hardware Monochrome WebGL Stage Preview](./docs/preview-en.png)

An interactive audio-visual web portfolio for **Cycling '74 Max 9 / Jitter / RNBO** patches, adapted for the browser with **Three.js (GLSL)**, **Web Audio API**, and **AudioWorklet**.

The site runs 100% client-side with zero build step or backend: the hero stage renders procedural 3D sculptures, instanced cube swarms, point clouds, attractor particle systems, wireframe terrains, and a GPU shader video synthesizer in real time, synced to a generative synthesizer.

---

## Features

- **Bilingual UI (RU / EN)** — instant language switcher in the top bar with `localStorage` persistence.
- **Interactive WebGL Stage (8 render modes, 16 presets)** — half-edge geometry (`icosphere`, `torus`, `cube`, `sphere`), instanced 3D cube swarms, 6,000-point torus clouds, 3-attractor particle systems, wireframe terrains, and a custom GLSL video synth.
- **Generative Web Audio Synthesizer** — D-minor/Dorian step sequencer, 2-op FM Pluck with stereo ping-pong delay, Sub-Bass pulse, and an atmospheric detuned saw drone pad with an LFO low-pass filter.
- **Real-Time Audio Reactivity** — dual smoothed `AnalyserNode` meters (Sub and FM) drive wave amplitude, deformation, glow, and scale, paired with a live spectrum bar.
- **Live Control Dock (`LIVE CONTROLS`)** — dropdown selector for all 16 scenes, quick presets, and live sliders (`Wave Freq`, `Twist`, `Dimples`, `Roughness`, `Tempo`, `Wireframe Shell`).
- **15-Project Showcase with Filtering** — category tabs (`Geometry & Sculptures`, `3D Swarms`, `Particles & Clouds`, `Terrain & Video Synth`) and direct `.maxpat` downloads for Max 9.

---

## Quick Start

Install dependencies once and run the local Vite dev server (bundles Three.js locally with zero CDN dependency):

```bash
npm install
npm run dev
```

Build an optimized static production bundle into `dist/` (automatically copies `patches/` and `rnbo/`):

```bash
npm run build
npm run preview
```

### RNBO WebAssembly (Optional)

To run compiled Max 9 `rnbo~` DSP directly in the browser, drop your exported `patch.export.json` into `rnbo/` — see [rnbo/README.md](./rnbo/README.md).

---

## Project Catalog (15 Patches)

| Project | Category | WebGL Mode | Max 9 Source |
| :--- | :--- | :--- | :--- |
| **Cyber Crystal Sculpture** | Geometry & Sculptures | `mesh` (`icosphere`) | `patches/cyber_crystal.maxpat` |
| **Neon Torus Resonance** | Geometry & Sculptures | `mesh` (`torus`) | `patches/neon_torus.maxpat` |
| **Liquid Gold Monograph** | Geometry & Sculptures | `mesh` (`sphere`) | `patches/liquid_gold.maxpat` |
| **Glitch Monolith** | Geometry & Sculptures | `mesh` (`cube`) | `patches/glitch_monolith.maxpat` |
| **Obsidian Torus v2** | Geometry & Sculptures | `obsidian` | `patches/obsidian_torus_v2.maxpat` |
| **Organic Matter** | Geometry & Sculptures | `mesh` (`sphere`) | `patches/organic_matter.maxpat` |
| **Jitter Kinetic AV** | Geometry & Sculptures | `kinetic` | `patches/jitter_kinetic_av.maxpat` |
| **Jitter Swarm 01** | 3D Swarms | `swarm` (`16×16`) | `patches/jitter_swarm_01_fixed.maxpat` |
| **Jitter Swarm 02 Pro** | 3D Swarms | `swarm` (`18×18`) | `patches/jitter_swarm_02_pro.maxpat` |
| **Jitter Swarm 03 Ultimate** | 3D Swarms | `swarm` + core | `patches/jitter_swarm_03_ultimate.maxpat` |
| **Jitter Swarm Pure** | 3D Swarms | `swarm` (`14×14`) | `patches/jitter_swarm_pure.maxpat` |
| **Jitter Pointcloud 02** | Particles & Clouds | `pointcloud` (6,000 pts) | `patches/jitter_pointcloud_02.maxpat` |
| **Particle Field** | Particles & Clouds | `particles` (3 attractors) | `patches/particle_field.maxpat` |
| **Jitter Terrain 04** | Terrain & Video Synth | `terrain` (46×46 grid) | `patches/jitter_terrain_04.maxpat` |
| **Jitter VSynth 03** | Terrain & Video Synth | `vsynth` (GLSL shader) | `patches/jitter_vsynth_03.maxpat` |

Additional stage preset: **Zen Porcelain** (`mesh` / `icosahedron`).

---

## Project Structure

```text
av-portfolio/
├── index.html             # Main page: Hero 3D stage, Control Dock, project grid, Pipeline
├── styles.css             # Dark glassmorphism theme, responsive card grid, filters, lang switcher
├── app.js                 # Engine wiring, render loop, UI events, i18n, filters, spectrum bar
├── i18n.js                # Bilingual (RU / EN) translation dictionary
├── visual-engine.js       # Three.js engine: 8 render modes and 16 presets
├── audio-engine.js        # Web Audio API: FM Pluck, Sub-Bass, Drone Pad, Stereo Delay, AnalyserNode
├── patches/               # 15 downloadable Max 9 (.maxpat) patches
├── README.md              # Project overview (EN)
├── README.ru.md           # Project overview (RU)
└── docs/
    ├── ARCHITECTURE.md    # Max 9 → Web architecture & extension guide (EN)
    ├── ARCHITECTURE.ru.md # Max 9 → Web architecture & extension guide (RU)
    ├── PATCHES.md         # Detailed Max 9 patch catalog (EN)
    └── PATCHES.ru.md      # Detailed Max 9 patch catalog (RU)
```

---

## Deployment

This is a pure static site with no build step:

- **GitHub Pages**: `Settings → Pages → Deploy from branch (main / root)`.
- **Vercel / Netlify**: connect the repository or drag-and-drop the folder (Build Command: empty, Output Directory: `.`).

---

## Documentation

- [docs/ARCHITECTURE.md](./docs/ARCHITECTURE.md) ([Русский](./docs/ARCHITECTURE.ru.md)) — visual and audio engine internals, Max 9 → Web mapping, and how to add new scenes.
- [docs/PATCHES.md](./docs/PATCHES.md) ([Русский](./docs/PATCHES.ru.md)) — full reference for all 15 `.maxpat` files, Max 9 requirements, and Jitter/MSP objects used.
