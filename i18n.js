/**
 * Bilingual (RU / EN) dictionary for AV // LAB Portfolio.
 */

export const TRANSLATIONS = {
  ru: {
    pageTitle: "AV LAB — Интерактивное аудио-визуальное портфолио",
    navStage: "Сцена",
    navProjects: "Проекты",
    navGuide: "Руководство",
    navAbout: "О проекте",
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
    guideEyebrow: "MANUAL / DOCUMENTATION",
    guideTitle: "Руководство и возможности",
    ariaManualTabs: "Разделы документации",
    tabQuickstart: "01 · Быстрый старт",
    tabCapabilities: "02 · Возможности",
    tabDocs: "03 · Max 9 / RNBO",
    qs1Title: "Запусти звук и сцену",
    qs1Desc:
      "Нажми <strong>«Включить звук»</strong> вверху экрана. Веб-синтезатор сразу оживит 3D-геометрию и 1px-осциллограф <code>SCOPE~</code>.",
    qs2Title: "Выбирай патчи и мелодии",
    qs2Desc:
      "Переключай любые из <strong>16 сцен</strong> и <strong>7 аудио-движков</strong> (включая <code>RNBO AudioWorklet</code>) в панели <code>INSPECTOR</code> или с карточек архива.",
    qs3Title: "Управляй в реальном времени",
    qs3Desc:
      "Тяни фейдеры <code>Wave Freq</code>, <code>Twist</code>, <code>Dimples</code>, <code>Roughness</code> и <code>Tempo</code>, переключай <code>Wireframe</code> и <code>Bloom Post-FX</code>.",
    qs4Title: "Скачивай исходники Max 9",
    qs4Desc:
      "У каждой работы есть кнопка <code>.maxpat</code> — открой файл напрямую в <strong>Cycling '74 Max 9</strong>, чтобы разобрать или доработать оригинальный патч.",
    ctrlOrbit: "Вращение камеры",
    ctrlZoom: "Приближение / зум",
    ctrlSpace: "Старт / стоп звука",
    ctrlLang: "Переключение языка",
    cap1Title: "Шейдерная деформация",
    cap1Desc:
      "Волны, скручивание, вмятины, облако из <strong>24 000 точек</strong>, ландшафт <strong>64×64</strong> и видеосинтез <code>VSynth 03</code> считаются на GPU через GLSL.",
    cap2Title: "Адаптивный Bloom",
    cap2Desc:
      "Конвейер <code>EffectComposer → UnrealBloomPass → OutputPass</code> мягко подсвечивает яркие грани и автоматически отключается на мобильных для экономии батареи.",
    cap3Title: "7 генеративных движков",
    cap3Desc:
      "6 музыкальных Web Audio синтезаторов (Dorian, C Minor Synthwave, Deep Dub, Ambient, Lydian, Phrygian) + по-сэмпловый <code>AudioWorklet</code> на базе <code>rnbo_av_synth.rnbopat</code>.",
    cap4Title: "Аудио-реактивность 60 Гц",
    cap4Desc:
      "Шина <code>low / high / amp / pulse</code> и двойной RMS-анализатор (<code>fftSize = 1024</code>) с плавным демпфированием исключают дёргания модели.",
    cap5Title: "16 исходных патчей",
    cap5Desc:
      "Полная коллекция валидированных <code>.maxpat</code> и <code>.rnbopat</code> файлов с фильтрацией по категориям: Geometry, Swarms, Particles, Terrain/FX и RNBO DSP.",
    cap6Title: "Двойной режим запуска",
    cap6Desc:
      "Собирается локально в автономный бандл через <strong>Vite</strong> (без CDN) и одновременно открывается напрямую через статический сервер благодаря fallback <code>importmap</code>.",
    pipe1Title: "Геометрия",
    pipe1Desc:
      "<code>jit.geom.shape</code> + <code>waves</code> + <code>twist</code> + <code>dimples</code> → в браузере это GPU-деформация в <strong>Three.js / GLSL</strong> на 60 FPS.",
    pipe2Title: "Синтез звука",
    pipe2Desc:
      "<code>cycle~</code>, <code>saw~</code>, <code>lores~</code>, <code>svf~</code>, <code>delay~</code>, <code>tanh~</code> → работает через <strong>Web Audio API</strong>, <strong>AudioWorklet</strong> или экспорт <strong>RNBO WASM</strong>.",
    pipe3Title: "Аудио → 3D связь",
    pipe3Desc:
      "<code>peakamp~</code> / <code>outport low high pulse</code> → в вебе это <code>AnalyserNode</code> и 60 Гц шина <code>port.postMessage</code>, управляющие шейдерами.",
    pipe4Title: "Запуск в Max 9",
    pipe4Desc:
      "Откройте любой скачанный <code>.maxpat</code> в <strong>Cycling '74 Max 9</strong> (GL3 + встроенный пакет <em>Jitter Tools</em>) и включите DSP через <code>ezdac~</code>.",
    aboutEyebrow: "ABOUT / LAB MANIFESTO",
    aboutTitle: "О проекте AV // LAB",
    aboutLead:
      "<strong>AV // LAB</strong> — это интерактивная лаборатория и открытое портфолио аудио-визуальных систем, созданных в <strong>Cycling '74 Max 9 / Jitter / RNBO</strong> и перенесённых в браузер.",
    aboutBody:
      "Главная идея проекта — показать процедурную 3D-графику и генеративный звук не в виде статичных видеороликов, а как живой инструмент, который можно покрутить, послушать, настроить в реальном времени и скачать в виде исходного патча <code>.maxpat</code>.",
    aboutDesign:
      "Интерфейс сознательно выдержан в эстетике <strong>Hardware Monochrome</strong> (в духе студийного оборудования и Max Inspector), чтобы единственным источником цвета и динамики оставалась сама 3D-инсталляция.",
    specEngine: "3D-ДВИЖОК",
    specAudio: "АУДИО / DSP",
    specModes: "РЕЖИМЫ СЦЕНЫ",
    specArchive: "АРХИВ MAX 9",
    specBuild: "СБОРКА И ТЕСТЫ",
    footerLeft: "AV // LAB — WebGL + Web Audio Портфолио",
    footerRight: "Создано на базе Cycling '74 Max 9.2 Jitter Geometry",
  },
  en: {
    pageTitle: "AV LAB — Interactive Audio-Visual Portfolio",
    navStage: "Stage",
    navProjects: "Archive",
    navGuide: "Guide",
    navAbout: "About",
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
    guideEyebrow: "MANUAL / DOCUMENTATION",
    guideTitle: "User Guide & Capabilities",
    ariaManualTabs: "Documentation sections",
    tabQuickstart: "01 · Quick Start",
    tabCapabilities: "02 · Capabilities",
    tabDocs: "03 · Max 9 / RNBO",
    qs1Title: "Start Audio & Stage",
    qs1Desc:
      "Click <strong>“Start Audio”</strong> at the top. The generative synth immediately animates the 3D geometry and the live 1px <code>SCOPE~</code> oscilloscope.",
    qs2Title: "Switch Patches & Melodies",
    qs2Desc:
      "Choose any of the <strong>16 scenes</strong> and <strong>7 audio engines</strong> (including <code>RNBO AudioWorklet</code>) inside <code>INSPECTOR</code> or from the archive cards.",
    qs3Title: "Sculpt in Real Time",
    qs3Desc:
      "Adjust <code>Wave Freq</code>, <code>Twist</code>, <code>Dimples</code>, <code>Roughness</code>, and <code>Tempo</code> faders, or toggle <code>Wireframe</code> and <code>Bloom Post-FX</code>.",
    qs4Title: "Download Max 9 Sources",
    qs4Desc:
      "Every card includes a <code>.maxpat</code> button — open the file directly in <strong>Cycling '74 Max 9</strong> to inspect or customize the original patch.",
    ctrlOrbit: "Orbit camera",
    ctrlZoom: "Zoom in / out",
    ctrlSpace: "Play / pause audio",
    ctrlLang: "Switch language",
    cap1Title: "GPU GLSL Deformation",
    cap1Desc:
      "Waves, twist, dimples, a <strong>24,000-point</strong> torus cloud, a <strong>64×64</strong> wireframe terrain, and <code>VSynth 03</code> all execute on the GPU via GLSL.",
    cap2Title: "Adaptive Bloom Post-FX",
    cap2Desc:
      "An <code>EffectComposer → UnrealBloomPass → OutputPass</code> pipeline adds restrained gallery glow on desktop and automatically disables on mobile to save battery.",
    cap3Title: "7 Generative Audio Engines",
    cap3Desc:
      "6 musical Web Audio synths (Dorian, C Minor Synthwave, Deep Dub, Ambient, Lydian, Phrygian) plus a sample-accurate <code>AudioWorklet</code> mirroring <code>rnbo_av_synth.rnbopat</code>.",
    cap4Title: "60 Hz Audio Reactivity",
    cap4Desc:
      "A <code>low / high / amp / pulse</code> modulation bus and dual RMS analysers (<code>fftSize = 1024</code>) with liquid damping keep 3D motion completely smooth.",
    cap5Title: "16 Source Patches",
    cap5Desc:
      "A curated archive of validated <code>.maxpat</code> and <code>.rnbopat</code> patches filterable by Geometry, Swarms, Particles, Terrain/FX, and RNBO DSP.",
    cap6Title: "Dual-Mode Portability",
    cap6Desc:
      "Bundles locally with zero CDN dependency via <strong>Vite</strong> while remaining directly runnable on static servers through its automatic fallback <code>importmap</code>.",
    pipe1Title: "Geometry",
    pipe1Desc:
      "<code>jit.geom.shape</code> + <code>waves</code> + <code>twist</code> + <code>dimples</code> → real-time GPU deformation in <strong>Three.js / GLSL</strong> at 60 FPS.",
    pipe2Title: "Sound Synthesis",
    pipe2Desc:
      "<code>cycle~</code>, <code>saw~</code>, <code>lores~</code>, <code>svf~</code>, <code>delay~</code>, <code>tanh~</code> → powered by <strong>Web Audio API</strong>, <strong>AudioWorklet</strong>, or <strong>RNBO WASM</strong>.",
    pipe3Title: "Audio → 3D Link",
    pipe3Desc:
      "<code>peakamp~</code> / <code>outport low high pulse</code> → smoothed <code>AnalyserNode</code> meters and a 60 Hz <code>port.postMessage</code> bus driving shaders.",
    pipe4Title: "Running in Max 9",
    pipe4Desc:
      "Open any downloaded <code>.maxpat</code> in <strong>Cycling '74 Max 9</strong> (GL3 + bundled <em>Jitter Tools</em>) and enable DSP via <code>ezdac~</code>.",
    aboutEyebrow: "ABOUT / LAB MANIFESTO",
    aboutTitle: "About AV // LAB",
    aboutLead:
      "<strong>AV // LAB</strong> is an interactive laboratory and open portfolio of real-time audio-visual systems built with <strong>Cycling '74 Max 9 / Jitter / RNBO</strong> and adapted for the web.",
    aboutBody:
      "Instead of static video reels, every piece is presented as a live playable instrument you can orbit, hear, modulate in real time, and download as a native <code>.maxpat</code> patch.",
    aboutDesign:
      "The interface follows a restrained <strong>Hardware Monochrome</strong> aesthetic inspired by studio gear and the Max Inspector — keeping the 3D WebGL artwork as the sole source of color and motion.",
    specEngine: "3D ENGINE",
    specAudio: "AUDIO / DSP",
    specModes: "STAGE MODES",
    specArchive: "MAX 9 ARCHIVE",
    specBuild: "BUILD & TESTS",
    footerLeft: "AV // LAB — WebGL + Web Audio Portfolio",
    footerRight: "Built alongside Cycling '74 Max 9.2 Jitter Geometry",
  },
};
