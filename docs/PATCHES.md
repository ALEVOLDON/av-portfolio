> **English** | [Русский](./PATCHES.ru.md)

# Max 9 Patches Reference (`patches/`)

All 15 `.maxpat` files in `patches/` are designed for **Cycling '74 Max 9** (`File → Open...`).

---

## Requirements

- **Cycling '74 Max 9** (GL3 engine, `jit.geom.*` and `jit.gl.pbr` support).
- Built-in **Jitter Tools** package (bundled with Max 9; required for patches using `jit.fx.*` and `bloom-hq`).
- For audio-reactive patches, enable DSP via `ezdac~` or the main `toggle` inside the patch.

---

## 1. Geometry & Sculptures

### `cyber_crystal.maxpat`, `neon_torus.maxpat`, `liquid_gold.maxpat`, `glitch_monolith.maxpat`
- **Source**: `jitter-geom-av` family (four tuned presets of a single audio-visual pipeline).
- **Objects**: `jit.geom.shape`, `jit.geom.waves`, `jit.geom.twist`, `jit.geom.dimples`, `jit.geom.tomesh`, `saw~`, `cycle~`, `lores~`, `tapin~`/`tapout~`.
- **Notes**: supports external OSC control and live shape/material switching.

### `obsidian_torus_v2.maxpat`
- **Source**: `obsidian-torus` (v2 iteration).
- **Objects**: `jit.geom.shape`, `jit.geom.dimples`, `jit.geom.twist`, `jit.geom.distribute`, `jit.geom.topoints` + MSP synth.
- **Description**: dark glossy torus with an inner icosahedron and distributed crystalline elements.

### `organic_matter.maxpat`
- **Source**: `organic-matter`.
- **Objects**: `jit.gen`, `jit.gl.pbr`, 3-point neon lighting (Electric Cyan / Deep Violet / Magenta).
- **Description**: standalone 3D scene with zero external dependencies. On load, `loadbang` resets parameters and opens the `organic_world` render window (`1280×720`, FSAA).

### `jitter_kinetic_av.maxpat`
- **Source**: `jitter-kinetic-av`.
- **Objects**: `jit.geom.shape` (icosphere), `jit.geom.waves`, `jit.geom.twist`, `jit.geom.tomesh`, `jit.expr`, `jit.gl.gridshape`, `jit.gl.environment` + MSP.
- **Description**: hybrid kinetic system uniting half-edge geometry with an orbital cube array.

---

## 2. 3D Swarms

### `jitter_swarm_01_fixed.maxpat`
- **Source**: `jitter-swarm-01` (fixed revision).
- **Objects**: `jit.bfg` (`noise.simplex` 20×20), `jit.expr`, `jit.gl.multiple`, PBR/IBL lighting + MSP (`cycle~`, `saw~`, `svf~`, `lores~`).

### `jitter_swarm_02_pro.maxpat`
- **Source**: `jitter-swarm-02-pro`.
- **Objects**: multi-source neon lighting (`directional` + dual `point` lights), `jit.expr`, `jit.gl.environment`, `jit.gl.gridshape` + MSP (`sig~`, `svf~`, `lores~`).

### `jitter_swarm_03_ultimate.maxpat`
- **Source**: `jitter-swarm-03-ultimate`.
- **Objects**: 3D swarm (`jit.expr`, `jit.gl.gridshape`) + half-edge core (`jit.geom.shape`, `jit.geom.waves`, `jit.geom.tomesh`) + GPU FX (`jit.fx.camera`, `jit.fx.cf.tiltshift`, `jit.fx.wake`) + MSP with `tanh~` saturation.

### `jitter_swarm_pure.maxpat`
- **Source**: `jitter-swarm-pure`.
- **Objects**: lightweight `16×16` 3D swarm (`jit.bfg` `noise.simplex`, `jit.expr`, `jit.gl.gridshape`, `jit.gl.environment`) + MSP (`tri~`, `saw~`, `cycle~`, `svf~`, `tanh~`).

---

## 3. Particles & Point Clouds

### `jitter_pointcloud_02.maxpat`
- **Source**: `jitter-pointcloud-02`.
- **Objects**: `jit.geom.shape` (torus) → `jit.geom.waves` → `jit.geom.twist` → `jit.geom.distribute @count 6000` → `jit.geom.topoints` → `jit.gl.mesh @draw_mode points` + MSP.

### `particle_field.maxpat`
- **Source**: `particle-field`.
- **Objects**: double-buffered `jit.matrix` + `jit.gen` `codebox`, 3 orbital 3D attractors, `jit.gl.multiple` (1,000–5,000 spheres), `jit.fx.wake`, `jit.gl.pass @fxname bloom-hq`.
- **Controls in Max**: particle count (`1000`–`5000`), integration speed `dt`, attraction/repulsion, turbulence, trail length, color palette (`Neon Triad`, `Electric Cyan`, `Magenta-Violet Pulse`), and `FX Bypass`.

---

## 4. Terrain & Video Synth

### `jitter_terrain_04.maxpat`
- **Source**: `jitter-terrain-04`.
- **Objects**: `jit.bfg` (`48×48` `noise.simplex`) → `jit.expr` → `jit.gl.mesh @draw_mode quad_grid @poly_mode 1 1` → `jit.gl.node @capture 1` → `jit.fx.crt` + `jit.fx.pixelsorting` + MSP.

### `jitter_vsynth_03.maxpat`
- **Source**: `jitter-vsynth-03`.
- **Objects**: all-GPU video synthesizer using `jit.gl.bfg` (`distorted.simplex`), `jit.time`, FX chain `jit.fx.ameba` → `jit.fx.sobel` → `jit.fx.wake` → `jit.fx.hue`, `jit.gl.pass` (`bloom-hq`), `jit.gl.videoplane` + MSP.
