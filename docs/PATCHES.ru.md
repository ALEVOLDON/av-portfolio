> [English](./PATCHES.md) | **Русский**

# Справочник патчей Max 9 (`patches/`)

Все 15 файлов `.maxpat` в папке `patches/` предназначены для открытия в **Cycling '74 Max 9** (`File → Open...`).

---

## Общие требования

- **Cycling '74 Max 9** (GL3 движок, поддержка `jit.geom.*` и `jit.gl.pbr`).
- Встроенный пакет **Jitter Tools** (входит в Max 9; требуется для патчей с `jit.fx.*` и `bloom-hq`).
- Для патчей со звуком включите аудио-движок через `ezdac~` или главный `toggle` внутри патча.

---

## 1. Geometry & Sculptures

### `cyber_crystal.maxpat`, `neon_torus.maxpat`, `liquid_gold.maxpat`, `glitch_monolith.maxpat`
- **Источник**: семейство `jitter-geom-av` (четыре настроенных пресета одного аудио-визуального конвейера).
- **Объекты**: `jit.geom.shape`, `jit.geom.waves`, `jit.geom.twist`, `jit.geom.dimples`, `jit.geom.tomesh`, `saw~`, `cycle~`, `lores~`, `tapin~`/`tapout~`.
- **Особенность**: поддерживают внешнее OSC-управление и переключение форм/материалов.

### `obsidian_torus_v2.maxpat`
- **Источник**: `obsidian-torus` (итерация v2).
- **Объекты**: `jit.geom.shape`, `jit.geom.dimples`, `jit.geom.twist`, `jit.geom.distribute`, `jit.geom.topoints` + MSP-синтез.
- **Описание**: тёмный тор с внутренним икосаэдром и распределёнными кристаллическими элементами.

### `organic_matter.maxpat`
- **Источник**: `organic-matter`.
- **Объекты**: `jit.gen`, `jit.gl.pbr`, трёхточечное неоновое освещение (Electric Cyan / Deep Violet / Magenta).
- **Описание**: автономная 3D-сцена без внешних зависимостей. При загрузке `loadbang` сбрасывает параметры и запускает рендер в окне `organic_world` (`1280×720`, FSAA).

### `jitter_kinetic_av.maxpat`
- **Источник**: `jitter-kinetic-av`.
- **Объекты**: `jit.geom.shape` (icosphere), `jit.geom.waves`, `jit.geom.twist`, `jit.geom.tomesh`, `jit.expr`, `jit.gl.gridshape`, `jit.gl.environment` + MSP.
- **Описание**: гибридная сцена, объединяющая half-edge геометрию и кинетический массив кубов.

---

## 2. 3D Swarms

### `jitter_swarm_01_fixed.maxpat`
- **Источник**: `jitter-swarm-01` (исправленная версия `_fixed`).
- **Объекты**: `jit.bfg` (`noise.simplex` 20×20), `jit.expr`, `jit.gl.multiple`, PBR/IBL освещение + MSP (`cycle~`, `saw~`, `svf~`, `lores~`).

### `jitter_swarm_02_pro.maxpat`
- **Источник**: `jitter-swarm-02-pro`.
- **Объекты**: многоисточниковое неоновое освещение (`directional` + два `point` света), `jit.expr`, `jit.gl.environment`, `jit.gl.gridshape` + MSP (`sig~`, `svf~`, `lores~`).

### `jitter_swarm_03_ultimate.maxpat`
- **Источник**: `jitter-swarm-03-ultimate`.
- **Объекты**: 3D-рой (`jit.expr`, `jit.gl.gridshape`) + half-edge ядро (`jit.geom.shape`, `jit.geom.waves`, `jit.geom.tomesh`) + GPU-эффекты (`jit.fx.camera`, `jit.fx.cf.tiltshift`, `jit.fx.wake`) + MSP с `tanh~` сатурацией.

### `jitter_swarm_pure.maxpat`
- **Источник**: `jitter-swarm-pure`.
- **Объекты**: облегчённая версия 3D-роя `16×16` (`jit.bfg` `noise.simplex`, `jit.expr`, `jit.gl.gridshape`, `jit.gl.environment`) + MSP (`tri~`, `saw~`, `cycle~`, `svf~`, `tanh~`).

---

## 3. Particles & Point Clouds

### `jitter_pointcloud_02.maxpat`
- **Источник**: `jitter-pointcloud-02`.
- **Объекты**: `jit.geom.shape` (torus) → `jit.geom.waves` → `jit.geom.twist` → `jit.geom.distribute @count 6000` → `jit.geom.topoints` → `jit.gl.mesh @draw_mode points` + MSP.

### `particle_field.maxpat`
- **Источник**: `particle-field`.
- **Объекты**: двойная буферизация `jit.matrix` + `jit.gen` `codebox`, 3 орбитальных 3D-аттрактора, `jit.gl.multiple` (1000–5000 сфер), `jit.fx.wake`, `jit.gl.pass @fxname bloom-hq`.
- **Управление в Max**: количество частиц (`1000`–`5000`), скорость `dt`, притяжение/отталкивание, турбулентность, длина следов, выбор палитры (`Neon Triad`, `Electric Cyan`, `Magenta-Violet Pulse`), `FX Bypass`.

---

## 4. Terrain & Video Synth

### `jitter_terrain_04.maxpat`
- **Источник**: `jitter-terrain-04`.
- **Объекты**: `jit.bfg` (`48×48` `noise.simplex`) → `jit.expr` → `jit.gl.mesh @draw_mode quad_grid @poly_mode 1 1` → `jit.gl.node @capture 1` → `jit.fx.crt` + `jit.fx.pixelsorting` + MSP.

### `jitter_vsynth_03.maxpat`
- **Источник**: `jitter-vsynth-03`.
- **Объекты**: GPU-видеосинтезатор на `jit.gl.bfg` (`distorted.simplex`), `jit.time`, цепочка эффектов `jit.fx.ameba` → `jit.fx.sobel` → `jit.fx.wake` → `jit.fx.hue`, постобработка `jit.gl.pass` (`bloom-hq`), вывод на `jit.gl.videoplane` + MSP.
