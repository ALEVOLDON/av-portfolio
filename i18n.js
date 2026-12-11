/**
 * Bilingual (RU / EN) dictionary for AV // LAB Portfolio.
 */

export const TRANSLATIONS = {
  ru: {
    pageTitle: "AV LAB — Интерактивное аудио-визуальное портфолио",
    navStage: "Сцена",
    navProjects: "Проекты",
    navPipeline: "Max → Web",
    audioOff: "ЗВУК ВЫКЛ",
    audioOn: "ЗВУК ВКЛ",
    heroEyebrow: "CYCLING '74 MAX 9 / WEBGL + WEB AUDIO",
    heroTitle: 'Jitter Geometry<br /><span class="title-muted">в браузере</span>',
    heroSubtitle:
      "Интерактивная веб-версия патчей из Max 9: процедурная деформация меша (Waves + Twist + Dimples), 3D-рои, частицы и GPU-видеосинтезатор работают в реальном времени на Three.js и Web Audio API.",
    btnAudioStart: "Включить звук",
    btnAudioStop: "Остановить звук",
    btnExplore: "Архив проектов ↓",
    orbitHint: "DRAG: ВРАЩЕНИЕ · SCROLL: ЗУМ",
    dockTitle: "INSPECTOR",
    dockCollapseTitle: "Свернуть/развернуть",
    dockActiveScene: "Активная сцена (16 патчей)",
    ariaSceneSelect: "Выбор 3D-сцены",
    ariaTrackSelect: "Выбор мелодии",
    ariaFilterBar: "Фильтр проектов",
    dockMelody: "Мелодия / синтезатор",
    trackCrystalFm: "Crystal FM (D Dorian · Арпеджио)",
    trackKineticArp: "Kinetic Synthwave (C Minor · Бас + Арп)",
    trackObsidianDub: "Obsidian Deep Dub (F Minor · Даб-аккорды)",
    trackLiquidAmbient: "Liquid Ambient (A Minor · Плавный дрон)",
    trackCosmicParticles: "Cosmic Attractors (E Lydian · Колокольчики)",
    trackCyberGlitch: "Cyber Glitch (D Phrygian · Кислотный бас)",
    trackRnboWasm: "RNBO AV Engine (Max DSP / WASM)",
    rnboBusLabel: "ШИНА RNBO: LOW / HIGH / PULSE",
    dockParams: "Параметры геометрии и звука",
    dockWireframe: "Голографическая сетка (Wireframe)",
    dockBloom: "Bloom постобработка (GPU)",
    optGroupGeometry: "Geometry & Sculptures",
    optGroupSwarm: "3D Swarms",
    optGroupParticles: "Particles & Point Clouds",
    optGroupVideo: "Terrain & GPU Video Synth",
    projectsEyebrow: "ARCHIVE / 16 PATCHES",
    projectsTitle: "Аудио-визуальные проекты",
    projectsDesc:
      "Коллекция из 16 аудио-визуальных патчей Max 9 / Jitter / RNBO. Нажми <strong>«На сцену ↗»</strong> у любой работы, чтобы загрузить её интерактивную WebGL-версию наверху, или скачай исходный <code>.maxpat</code>.",
    filterAll: "Все [16]",
    filterGeometry: "Geometry [07]",
    filterSwarm: "Swarms [04]",
    filterParticles: "Particles [02]",
    filterVideo: "Terrain / FX [02]",
    filterAudio: "RNBO DSP [01]",
    btnLoadStage: "На сцену ↗",
    btnLoadRnbo: "Запустить RNBO ↗",
    cardDescRnboEngine:
      "Модульный аудиосинтезатор на базе <code>rnbo~</code> (<code>base_freq</code>, <code>cutoff</code>, <code>rate</code>, <code>gain</code>) с 60 Гц шиной модуляции <code>low / high / amp / pulse</code> и поддержкой WebAssembly.",
    cardDescCyberCrystal:
      "Процедурная икосфера с радиальными волнами от саб-баса, кристальными гранями от FM-синта и голографической оболочкой.",
    cardDescNeonTorus:
      "Скрученный тор с быстрым темпом 165 мс, неоновым PBR-свечением и агрессивным сдвигом фазы волн в такт арпеджио.",
    cardDescLiquidGold:
      "Медленная органическая сфера из жидкого металла под глубокий дрон-пэд с плавной модуляцией фильтра.",
    cardDescGlitchMonolith:
      "Высокочастотная деформация куба с сильным скручиванием и быстрыми перкуссионными FM-импульсами.",
    cardDescObsidianTorus:
      "Тёмный глянцевый тор с внутренним икосаэдром, распределёнными кристаллическими элементами и сопутствующей Blender-сценой.",
    cardDescOrganicMatter:
      "Процедурно деформируемая органическая сфера в <code>jit.gen</code> с PBR-материалом и неоновым трёхточечным освещением (Cyan / Violet / Magenta).",
    cardDescKineticAv:
      "Гибридная кинетическая система: центральная half-edge икосфера, орбитальный массив кубов на <code>jit.expr</code>, окружение и MSP-движок.",
    cardDescSwarm01:
      "Аудиореактивный 3D-рой кубов на базе <code>jit.bfg</code> (simplex noise 20×20), <code>jit.gl.multiple</code>, PBR/IBL освещения и MSP-синтезатора.",
    cardDescSwarm02:
      "Продвинутая версия 3D-роя с многоисточниковым неоновым освещением (directional + два point света) и расширенным MSP-трактом.",
    cardDescSwarm03:
      "Комплексная сцена: 3D-рой вокруг half-edge ядра, GPU-постобработка (<code>tiltshift</code>, <code>jit.fx.wake</code>) и MSP-синтез с <code>tanh~</code> сатурацией.",
    cardDescSwarmPure:
      "Облегчённая «чистая» версия 3D-роя 16×16 на базе <code>noise.simplex</code>, <code>jit.expr</code> и минималистичного MSP-синтезатора (<code>tri~</code>, <code>saw~</code>, <code>tanh~</code>).",
    cardDescPointcloud02:
      "Генеративное облако из 6000 точек на поверхности деформированного тора с аддитивным рендером и MSP-синтезом.",
    cardDescParticleField:
      "Интерактивная 3D-система частиц (1000–5000 сфер) с 3 орбитальными аттракторами, турбулентностью, <code>jit.fx.wake</code> и <code>bloom-hq</code>.",
    cardDescTerrain04:
      "Аудиореактивный 3D-ландшафт 48×48 в стиле wireframe (<code>quad_grid</code>) с захватом в <code>gl.node</code>, <code>jit.fx.crt</code> и <code>pixelsorting</code>.",
    cardDescVsynth03:
      "Шейдерный видеосинтезатор целиком на GPU: <code>distorted.simplex</code>, цепочка <code>ameba</code> → <code>sobel</code> → <code>wake</code> → <code>hue</code> и <code>bloom-hq</code>.",
    pipelineEyebrow: "ARCHITECTURE",
    pipelineTitle: "Как патч из Max 9 переносится на сайт",
    pipe1Title: "Геометрия",
    pipe1Desc:
      "<code>jit.geom.shape</code> + <code>waves</code> + <code>twist</code> + <code>dimples</code> → в браузере это вершинная деформация в <strong>Three.js</strong> на 60 FPS.",
    pipe2Title: "Синтез звука",
    pipe2Desc:
      "<code>cycle~</code>, <code>saw~</code>, <code>lores~</code>, <code>tapin~/tapout~</code> → на сайте работает через <strong>Web Audio API</strong> (или <strong>Tone.js</strong> / <strong>RNBO</strong>).",
    pipe3Title: "Аудио → 3D связь",
    pipe3Desc:
      "<code>peakamp~</code> + <code>scale</code> + <code>slide</code> → в вебе это <code>AnalyserNode</code> со сглаживанием, который качает волны и свечение.",
    pipe4Title: "Публикация",
    pipe4Desc:
      "Статическая папка без бэкенда — деплоится бесплатно за 1 минуту на <strong>Vercel</strong>, <strong>Netlify</strong> или <strong>GitHub Pages</strong>.",
    footerLeft: "AV // LAB — WebGL + Web Audio Портфолио",
    footerRight: "Создано на базе Cycling '74 Max 9.2 Jitter Geometry",
  },
  en: {
    pageTitle: "AV LAB — Interactive Audio-Visual Portfolio",
    navStage: "Live Stage",
    navProjects: "Projects",
    navPipeline: "Max → Web",
    audioOff: "AUDIO OFF",
    audioOn: "AUDIO ON",
    heroEyebrow: "CYCLING '74 MAX 9 / WEBGL + WEB AUDIO",
    heroTitle: 'Jitter Geometry<br /><span class="title-muted">in the Browser</span>',
    heroSubtitle:
      "Interactive web adaptation of Cycling '74 Max 9 patches: procedural mesh deformation (Waves + Twist + Dimples), 3D swarms, particle systems, and a GPU video synth running live on Three.js and Web Audio API.",
    btnAudioStart: "Start Audio",
    btnAudioStop: "Stop Audio",
    btnExplore: "Archive ↓",
    orbitHint: "DRAG: ORBIT · SCROLL: ZOOM",
    dockTitle: "INSPECTOR",
    dockCollapseTitle: "Collapse/expand",
    dockActiveScene: "Active Scene (16 patches)",
    ariaSceneSelect: "Select 3D scene",
    ariaTrackSelect: "Select synth melody",
    ariaFilterBar: "Filter projects",
    dockMelody: "Melody / Synth Track",
    trackCrystalFm: "Crystal FM (D Dorian · Pluck)",
    trackKineticArp: "Kinetic Synthwave (C Minor · Bass + Arp)",
    trackObsidianDub: "Obsidian Deep Dub (F Minor · Dub Chords)",
    trackLiquidAmbient: "Liquid Ambient (A Minor · Smooth Drone)",
    trackCosmicParticles: "Cosmic Attractors (E Lydian · Bells)",
    trackCyberGlitch: "Cyber Glitch (D Phrygian · Acid Bass)",
    trackRnboWasm: "RNBO AV Engine (Max DSP / WASM)",
    rnboBusLabel: "RNBO BUS: LOW / HIGH / PULSE",
    dockParams: "Geometry & Audio Parameters",
    dockWireframe: "Holographic Wireframe Shell",
    dockBloom: "Bloom Post-FX (GPU)",
    optGroupGeometry: "Geometry & Sculptures",
    optGroupSwarm: "3D Swarms",
    optGroupParticles: "Particles & Point Clouds",
    optGroupVideo: "Terrain & GPU Video Synth",
    projectsEyebrow: "ARCHIVE / 16 PATCHES",
    projectsTitle: "Audio-Visual Projects",
    projectsDesc:
      "A collection of 16 Max 9 / Jitter / RNBO audio-visual patches. Click <strong>“Load to Stage ↗”</strong> on any card to run its interactive WebGL version above, or download the source <code>.maxpat</code>.",
    filterAll: "All [16]",
    filterGeometry: "Geometry [07]",
    filterSwarm: "Swarms [04]",
    filterParticles: "Particles [02]",
    filterVideo: "Terrain / FX [02]",
    filterAudio: "RNBO DSP [01]",
    btnLoadStage: "Load to Stage ↗",
    btnLoadRnbo: "Load RNBO ↗",
    cardDescRnboEngine:
      "Modular audio synthesizer built with <code>rnbo~</code> (<code>base_freq</code>, <code>cutoff</code>, <code>rate</code>, <code>gain</code>), a 60 Hz <code>low / high / amp / pulse</code> modulation bus, and WebAssembly export support.",
    cardDescCyberCrystal:
      "Procedural icosphere with sub-bass radial waves, FM-driven crystalline facets, and a holographic wireframe shell.",
    cardDescNeonTorus:
      "Twisted torus at a fast 165 ms tempo with neon PBR glow and aggressive wave phase shifting synced to the arpeggio.",
    cardDescLiquidGold:
      "Slow organic liquid-metal sphere paired with a deep drone pad and smooth LFO filter modulation.",
    cardDescGlitchMonolith:
      "High-frequency cube deformation with heavy twist and rapid percussive FM impulses.",
    cardDescObsidianTorus:
      "Dark glossy torus with an inner icosahedron, distributed crystalline elements, and an accompanying Blender scene.",
    cardDescOrganicMatter:
      "Procedurally deformed organic sphere in <code>jit.gen</code> with PBR material and 3-point neon lighting (Cyan / Violet / Magenta).",
    cardDescKineticAv:
      "Hybrid kinetic system combining a central half-edge icosphere, an orbital cube array via <code>jit.expr</code>, environment lighting, and an MSP engine.",
    cardDescSwarm01:
      "Audio-reactive 3D cube swarm powered by <code>jit.bfg</code> (20×20 simplex noise), <code>jit.gl.multiple</code>, PBR/IBL lighting, and an MSP synth.",
    cardDescSwarm02:
      "Advanced 3D swarm featuring multi-source neon lighting (directional + dual point lights) and an expanded MSP signal chain.",
    cardDescSwarm03:
      "Comprehensive scene uniting a 3D swarm around a half-edge core, GPU post-processing (<code>tiltshift</code>, <code>jit.fx.wake</code>), and MSP synthesis with <code>tanh~</code> saturation.",
    cardDescSwarmPure:
      "Lightweight 16×16 3D swarm built on <code>noise.simplex</code>, <code>jit.expr</code>, and a minimalist MSP synthesizer (<code>tri~</code>, <code>saw~</code>, <code>tanh~</code>).",
    cardDescPointcloud02:
      "Generative cloud of 6,000 points distributed across a deformed torus surface with additive rendering and MSP synthesis.",
    cardDescParticleField:
      "Interactive 3D particle system (1,000–5,000 spheres) with 3 orbital attractors, turbulence, <code>jit.fx.wake</code> trails, and <code>bloom-hq</code>.",
    cardDescTerrain04:
      "Audio-reactive 48×48 wireframe 3D terrain (<code>quad_grid</code>) captured via <code>gl.node</code> with <code>jit.fx.crt</code> and <code>pixelsorting</code>.",
    cardDescVsynth03:
      "All-GPU shader video synthesizer: <code>distorted.simplex</code>, <code>ameba</code> → <code>sobel</code> → <code>wake</code> → <code>hue</code> chain, and <code>bloom-hq</code>.",
    pipelineEyebrow: "ARCHITECTURE",
    pipelineTitle: "From Max 9 Patch to the Web",
    pipe1Title: "Geometry",
    pipe1Desc:
      "<code>jit.geom.shape</code> + <code>waves</code> + <code>twist</code> + <code>dimples</code> → real-time vertex deformation in <strong>Three.js</strong> at 60 FPS.",
    pipe2Title: "Sound Synthesis",
    pipe2Desc:
      "<code>cycle~</code>, <code>saw~</code>, <code>lores~</code>, <code>tapin~/tapout~</code> → powered in the browser by <strong>Web Audio API</strong> (or <strong>Tone.js</strong> / <strong>RNBO</strong>).",
    pipe3Title: "Audio → 3D Link",
    pipe3Desc:
      "<code>peakamp~</code> + <code>scale</code> + <code>slide</code> → smoothed <code>AnalyserNode</code> RMS meters driving waves and glow.",
    pipe4Title: "Deployment",
    pipe4Desc:
      "Pure static folder with zero backend — deploys free in 1 minute to <strong>Vercel</strong>, <strong>Netlify</strong>, or <strong>GitHub Pages</strong>.",
    footerLeft: "AV // LAB — WebGL + Web Audio Portfolio",
    footerRight: "Built alongside Cycling '74 Max 9.2 Jitter Geometry",
  },
};
