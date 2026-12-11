> [English](./ARCHITECTURE.md) | **Русский**

# Архитектура проекта (Max 9 → Web)

Документ описывает внутреннее устройство **AV // LAB**, соответствие между патчами **Cycling '74 Max 9 / Jitter** и веб-реализацией, а также порядок добавления новых проектов.

---

## 1. Соответствие конвейера Max 9 → Web

| Этап | Cycling '74 Max 9 / Jitter | Веб-реализация (`av-portfolio`) |
| :--- | :--- | :--- |
| **Геометрия** | `jit.geom.shape`, `waves`, `twist`, `dimples`, `tomesh` | Вершинная деформация в `Three.js` (`visual-engine.js`) |
| **Инстансинг / рои** | `jit.bfg`, `jit.expr`, `jit.gl.multiple`, `jit.gl.gridshape` | `THREE.InstancedMesh` с поэкземплярной матрицей и цветом |
| **Облака точек и частицы** | `jit.geom.distribute`, `topoints`, `jit.gen` `codebox` | `THREE.Points` + `BufferAttribute` (позиции, скорости, цвета) |
| **GPU-видеосинтез** | `jit.gl.bfg`, `jit.fx.ameba`, `sobel`, `wake`, `hue` | Пользовательский GLSL `THREE.ShaderMaterial` (domain-warped FBM + Sobel-контур) |
| **Синтез звука** | `cycle~`, `saw~`, `lores~`, `svf~`, `tapin~`/`tapout~` | `Web Audio API` (`audio-engine.js`) |
| **Аудио → 3D связь** | `peakamp~` → `scale` → `slide` | Два `AnalyserNode` (Sub и FM) с RMS-детектором и экспоненциальным сглаживанием |

---

## 2. Визуальный движок (`visual-engine.js`)

Класс `JitterWebVisualEngine` управляет единым контекстом `THREE.WebGLRenderer`, камерой, `OrbitControls`, освещением (ambient + 3 directional + audio-reactive `PointLight`) и фоновым полем звёзд.

При переключении пресета метод `applyPreset(key)` сравнивает `mode`, `shape`, `gridSize` и `hasCore`. Если тип сцены изменился, вызывается `_clearStage()` (с освобождением `geometry.dispose()` и `material.dispose()` для предотвращения утечек GPU-памяти) и `_buildMode()`.

### Поддерживаемые режимы (`mode`)

1. **`mesh`** — базовая процедурная скульптура (`icosphere`, `torus`, `sphere`, `cube`, `icosahedron`). Каждый кадр к исходным вершинам применяются 3D-волны, кристаллические вмятины (`dimples`) и скручивание вокруг оси Y (`twist`), поверх рендерится опциональная голографическая сетка (`wireMesh`).
2. **`kinetic`** — гибрид: центральная деформируемая икосфера + орбитальное двойное кольцо из 64 инстансированных кубов, вращающихся и пульсирующих в такт FM/Sub.
3. **`pointcloud`** — 6000 аддитивных точек, распределённых по поверхности тора и деформируемых волнами и скручиванием в реальном времени.
4. **`swarm`** — сетка кубов `gridSize × gridSize` (`THREE.InstancedMesh`) с волновым полем, закручиванием и палитрой. При `hasCore: true` (пресет `jitter_swarm_03_ultimate`) в центре сцены рендерится дополнительное деформируемое ядро.
5. **`terrain`** — сетка `PlaneGeometry(3.2, 3.2, 46, 46)`, деформируемая как аудио-реактивный wireframe-ландшафт.
6. **`vsynth`** — 16:9 видеоплоскость с кастомным GLSL-шейдером (`VSYNTH_VERT` / `VSYNTH_FRAG`): domain-warped FBM, градиентный Sobel-контур (`dFdx`/`dFdy`), циклическая палитра и сканлайны.
7. **`obsidian`** — тёмный глянцевый тор (`metalness: 0.92`, `roughness: 0.08`), внутренний светящийся икосаэдр и облако из 1400 кристаллических точек.
8. **`particles`** — физическая симуляция 2400 частиц, притягивающихся к 3 орбитальным 3D-аттракторам с ближним отталкиванием, вихревым вращением и турбулентностью (палитра Neon Triad).

---

## 3. Аудио-движок (`audio-engine.js`)

Класс `GenerativeAudioEngine` инициализирует `AudioContext` по клику пользователя:

- **Секвенсор**: интервальный триггер (`tempoMs` от 90 до 600 мс), случайный выбор нот из D-minor/Dorian лада (`SCALE_MIDI`).
- **Voice 1 (FM Pluck)**: 2-операторный FM-синтез → шина `fmBus` → `fmAnalyser` + стерео ping-pong delay (`delayL: 0.33s`, `delayR: 0.495s`).
- **Voice 2 (Sub-Bass)**: синус на октаву ниже → шина `subBus` → `subAnalyser`.
- **Voice 3 (Drone Pad)**: два расстроенных `sawtooth` (D2 + A2) → резонансный `lowpass` с LFO (`0.09 Hz`).
- **Мастер-шина**: `DynamicsCompressorNode` → `masterAnalyser` (64-бинный FFT для полосы спектра в UI) → `destination`.

---

## 4. Локализация (`i18n.js`)

Все строки интерфейса хранятся в словарях `TRANSLATIONS.ru` и `TRANSLATIONS.en` в файле `i18n.js`. Разметка использует атрибуты `data-i18n` (текст), `data-i18n-html` (HTML с тегами `<code>`/`<strong>`) и `data-i18n-label` (для `<optgroup label>`). Выбранный язык сохраняется в `localStorage` под ключом `avlab_lang`.

---

## 5. Как добавить новый проект

1. Скопируйте `.maxpat` файл в папку `patches/`.
2. Добавьте новый объект пресета в `PRESETS` в файле `visual-engine.js` (`label`, `mode`, параметры деформации, цвета и `tempo`).
3. Добавьте описания на русском и английском в `i18n.js`.
4. Добавьте `<option>` в `#sceneSelect` и карточку `<article class="card" data-category="...">` в `#cardsGrid` в `index.html`, обновив счётчики фильтров.
5. Проверьте синтаксис через `node --check app.js i18n.js visual-engine.js audio-engine.js`.
