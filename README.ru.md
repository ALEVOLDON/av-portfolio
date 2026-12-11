> [English](./README.md) | **Русский**

# AV // LAB — Интерактивное аудио-визуальное портфолио

[![Live Demo](https://img.shields.io/badge/Live_Demo-GitHub_Pages-f4f4f5?style=flat-square&logo=github)](https://alevoldon.github.io/av-portfolio/)

![AV // LAB — Превью интерактивной WebGL-сцены](./docs/preview-ru.png)

Интерактивное аудио-визуальное веб-портфолио для патчей **Cycling '74 Max 9 / Jitter / RNBO**, перенесённое в браузер на **Three.js (GLSL)**, **Web Audio API** и **AudioWorklet**.

Проект работает полностью на клиенте без сборки и бэкенда: на главной сцене в реальном времени рендерятся процедурные 3D-скульптуры, рои кубов, облака точек, системы частиц, wireframe-ландшафты и GPU-видеосинтезатор, синхронизированные с генеративным синтезатором.

---

## Возможности

- **Двуязычный интерфейс (RU / EN)** — мгновенный переключатель языка в верхней панели с сохранением выбора в `localStorage`.
- **Интерактивная WebGL-сцена (8 режимов рендеринга, 16 пресетов)** — от half-edge геометрии (`icosphere`, `torus`, `cube`, `sphere`) до инстансированных 3D-роев, 6000 точек, 3 орбитальных аттракторов и GLSL-шейдера видеосинтеза.
- **Генеративный синтезатор на Web Audio API** — шаговый секвенсор (D-minor / Dorian), 2-op FM Pluck со стерео ping-pong delay, Sub-Bass и атмосферный дрон-пэд с LFO-фильтром.
- **Аудио-реактивность в реальном времени** — два `AnalyserNode` (Sub и FM) со сглаживанием управляют амплитудой волн, деформацией, свечением и масштабом, плюс мини-спектроанализатор.
- **Живая панель управления (`LIVE CONTROLS`)** — выбор любой из 16 сцен, быстрые пресеты и слайдеры (`Wave Freq`, `Twist`, `Dimples`, `Roughness`, `Tempo`, `Wireframe Shell`).
- **Каталог из 15 проектов с фильтрацией** — фильтрация по категориям (`Geometry & Sculptures`, `3D Swarms`, `Particles & Clouds`, `Terrain & Video Synth`) и скачивание исходных `.maxpat` файлов для Max 9.

---

## Быстрый старт

Установите зависимости один раз и запустите локальный сервер Vite (Three.js бандлится локально, без зависимости от CDN):

```bash
npm install
npm run dev
```

Сборка оптимизированного статического бандла в `dist/` (автоматически копирует `patches/` и `rnbo/`):

```bash
npm run build
npm run preview
```

### RNBO WebAssembly (опционально)

Чтобы запускать скомпилированный DSP из Max 9 (`rnbo~`) прямо в браузере, поместите экспортированный `patch.export.json` в папку `rnbo/` — подробности в [rnbo/README.md](./rnbo/README.md).

---

## Каталог проектов (15 патчей)

| Проект | Категория | WebGL-режим | Исходник Max 9 |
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
| **Jitter Swarm 03 Ultimate** | 3D Swarms | `swarm` + ядро | `patches/jitter_swarm_03_ultimate.maxpat` |
| **Jitter Swarm Pure** | 3D Swarms | `swarm` (`14×14`) | `patches/jitter_swarm_pure.maxpat` |
| **Jitter Pointcloud 02** | Particles & Clouds | `pointcloud` (6000 pts) | `patches/jitter_pointcloud_02.maxpat` |
| **Particle Field** | Particles & Clouds | `particles` (3 attractors) | `patches/particle_field.maxpat` |
| **Jitter Terrain 04** | Terrain & Video Synth | `terrain` (46×46 grid) | `patches/jitter_terrain_04.maxpat` |
| **Jitter VSynth 03** | Terrain & Video Synth | `vsynth` (GLSL shader) | `patches/jitter_vsynth_03.maxpat` |

Дополнительный пресет на сцене: **Zen Porcelain** (`mesh` / `icosahedron`).

---

## Структура проекта

```text
av-portfolio/
├── index.html             # Главная страница: Hero 3D-сцена, Control Dock, каталог проектов, Pipeline
├── styles.css             # Тёмная glassmorphism-тема, адаптивная сетка карточек, фильтры, переключатель языка
├── app.js                 # Инициализация движков, цикл рендера, UI-события, i18n, фильтры, спектроанализатор
├── i18n.js                # Двуязычный словарь интерфейса (RU / EN)
├── visual-engine.js       # Three.js движок: 8 режимов рендеринга и 16 пресетов
├── audio-engine.js        # Web Audio API: FM Pluck, Sub-Bass, Drone Pad, Stereo Delay, AnalyserNode
├── patches/               # 15 исходных патчей Max 9 (.maxpat) для скачивания
├── README.md              # Обзор проекта (EN)
├── README.ru.md           # Обзор проекта (RU)
└── docs/
    ├── ARCHITECTURE.md    # Архитектура Max 9 → Web и гайд по расширению (EN)
    ├── ARCHITECTURE.ru.md # Архитектура Max 9 → Web и гайд по расширению (RU)
    ├── PATCHES.md         # Справочник по всем 15 .maxpat патчам (EN)
    └── PATCHES.ru.md      # Справочник по всем 15 .maxpat патчам (RU)
```

---

## Деплой

Проект полностью статический — не требует `npm run build` и серверной части:

- **GitHub Pages**: `Settings → Pages → Deploy from branch (main / root)`.
- **Vercel / Netlify**: подключите репозиторий или перетащите папку проекта в панель деплоя (Build Command: пусто, Output Directory: `.`).

---

## Подробная документация

- [docs/ARCHITECTURE.ru.md](./docs/ARCHITECTURE.ru.md) ([English](./docs/ARCHITECTURE.md)) — архитектура визуального и аудио движков, соответствие объектов Max 9 и веб-реализации, инструкция по добавлению новых сцен.
- [docs/PATCHES.ru.md](./docs/PATCHES.ru.md) ([English](./docs/PATCHES.md)) — описание всех 15 патчей Max 9, используемые объекты Jitter/MSP и требования для запуска.
