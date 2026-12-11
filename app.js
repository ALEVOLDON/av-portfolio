import { GenerativeAudioEngine } from "./audio-engine.js";
import { JitterWebVisualEngine, PRESETS } from "./visual-engine.js";
import { TRANSLATIONS } from "./i18n.js";

const canvas = document.getElementById("glCanvas");
const specCanvas = document.getElementById("spectrumCanvas");
const specCtx = specCanvas.getContext("2d");

const audio = new GenerativeAudioEngine();
const visual = new JitterWebVisualEngine(canvas);

// UI elements
const audioToggleBtn = document.getElementById("audioToggleBtn");
const audioBadge = document.getElementById("audioBadge");
const fpsBadge = document.getElementById("fpsBadge");
const dockCollapseBtn = document.getElementById("dockCollapseBtn");
const dockBody = document.getElementById("dockBody");
const sceneSelect = document.getElementById("sceneSelect");
const trackSelect = document.getElementById("trackSelect");

const slWaveFreq = document.getElementById("slWaveFreq");
const slTwist = document.getElementById("slTwist");
const slDimples = document.getElementById("slDimples");
const slRoughness = document.getElementById("slRoughness");
const slTempo = document.getElementById("slTempo");
const chkWireframe = document.getElementById("chkWireframe");

const valWaveFreq = document.getElementById("valWaveFreq");
const valTwist = document.getElementById("valTwist");
const valDimples = document.getElementById("valDimples");
const valRoughness = document.getElementById("valRoughness");
const valTempo = document.getElementById("valTempo");

function syncSlidersFromParams() {
  const p = visual.params;
  slWaveFreq.value = p.waveFreq;
  valWaveFreq.textContent = p.waveFreq.toFixed(1);

  slTwist.value = p.twist;
  valTwist.textContent = p.twist.toFixed(2);

  slDimples.value = p.dimples;
  valDimples.textContent = p.dimples.toFixed(2);

  slRoughness.value = p.roughness;
  valRoughness.textContent = p.roughness.toFixed(2);

  slTempo.value = p.tempo;
  valTempo.textContent = String(p.tempo);

  chkWireframe.checked = p.wireframe;
}

function selectPreset(key) {
  if (!PRESETS[key]) return;
  visual.applyPreset(key);
  audio.setTempo(PRESETS[key].tempo);
  if (PRESETS[key].track) {
    audio.setTrack(PRESETS[key].track);
    if (trackSelect && trackSelect.value !== PRESETS[key].track) {
      trackSelect.value = PRESETS[key].track;
    }
  }
  syncSlidersFromParams();

  document.querySelectorAll(".preset-btn").forEach((btn) => {
    btn.classList.toggle("active", btn.dataset.preset === key);
  });
  if (sceneSelect && sceneSelect.value !== key) {
    sceneSelect.value = key;
  }
}

// Audio toggle
let currentLang = localStorage.getItem("avlab_lang") === "en" ? "en" : "ru";

function updateAudioLabels() {
  const dict = TRANSLATIONS[currentLang];
  audioToggleBtn.querySelector(".btn-label").textContent = audio.running
    ? dict.btnAudioStop
    : dict.btnAudioStart;
  audioBadge.textContent = audio.running ? dict.audioOn : dict.audioOff;
}

function applyLanguage(lang) {
  if (!TRANSLATIONS[lang]) return;
  currentLang = lang;
  localStorage.setItem("avlab_lang", lang);
  document.documentElement.lang = lang;

  const dict = TRANSLATIONS[lang];
  document.title = dict.pageTitle;

  document.querySelectorAll("[data-i18n]").forEach((el) => {
    const key = el.dataset.i18n;
    if (dict[key] !== undefined) el.textContent = dict[key];
  });

  document.querySelectorAll("[data-i18n-html]").forEach((el) => {
    const key = el.dataset.i18nHtml;
    if (dict[key] !== undefined) el.innerHTML = dict[key];
  });

  document.querySelectorAll("[data-i18n-label]").forEach((el) => {
    const key = el.dataset.i18nLabel;
    if (dict[key] !== undefined) el.setAttribute("label", dict[key]);
  });

  dockCollapseBtn.title = dict.dockCollapseTitle;
  updateAudioLabels();

  document.querySelectorAll(".lang-btn").forEach((btn) => {
    btn.classList.toggle("active", btn.dataset.lang === lang);
  });
}

document.querySelectorAll(".lang-btn").forEach((btn) => {
  btn.addEventListener("click", () => applyLanguage(btn.dataset.lang));
});

audioToggleBtn.addEventListener("click", async () => {
  if (!audio.running) {
    await audio.start();
    audioToggleBtn.classList.add("playing");
    audioToggleBtn.querySelector(".btn-icon").textContent = "■";
    audioBadge.classList.add("active");
  } else {
    audio.stop();
    audioToggleBtn.classList.remove("playing");
    audioToggleBtn.querySelector(".btn-icon").textContent = "▶";
    audioBadge.classList.remove("active");
  }
  updateAudioLabels();
});

// Dock collapse
dockCollapseBtn.addEventListener("click", () => {
  const collapsed = dockBody.classList.toggle("collapsed");
  dockCollapseBtn.textContent = collapsed ? "+" : "−";
});

// Scene dropdown selector
if (sceneSelect) {
  sceneSelect.addEventListener("change", () => selectPreset(sceneSelect.value));
}

// Melody / track dropdown selector
if (trackSelect) {
  trackSelect.addEventListener("change", () => audio.setTrack(trackSelect.value));
}

// Preset buttons
document.querySelectorAll(".preset-btn").forEach((btn) => {
  btn.addEventListener("click", () => selectPreset(btn.dataset.preset));
});

// Category filter buttons
document.querySelectorAll(".filter-btn").forEach((btn) => {
  btn.addEventListener("click", () => {
    const filter = btn.dataset.filter;
    document.querySelectorAll(".filter-btn").forEach((b) => {
      b.classList.toggle("active", b === btn);
    });
    document.querySelectorAll("#cardsGrid .card").forEach((card) => {
      const match = filter === "all" || card.dataset.category === filter;
      card.classList.toggle("hidden", !match);
    });
  });
});

// Portfolio cards "Load to Stage" buttons
document.querySelectorAll("[data-load-preset]").forEach((btn) => {
  btn.addEventListener("click", () => {
    selectPreset(btn.dataset.loadPreset);
    window.scrollTo({ top: 0, behavior: "smooth" });
  });
});

// Sliders
slWaveFreq.addEventListener("input", () => {
  visual.params.waveFreq = parseFloat(slWaveFreq.value);
  valWaveFreq.textContent = visual.params.waveFreq.toFixed(1);
});

slTwist.addEventListener("input", () => {
  visual.params.twist = parseFloat(slTwist.value);
  valTwist.textContent = visual.params.twist.toFixed(2);
});

slDimples.addEventListener("input", () => {
  visual.params.dimples = parseFloat(slDimples.value);
  valDimples.textContent = visual.params.dimples.toFixed(2);
});

slRoughness.addEventListener("input", () => {
  visual.params.roughness = parseFloat(slRoughness.value);
  valRoughness.textContent = visual.params.roughness.toFixed(2);
});

slTempo.addEventListener("input", () => {
  const ms = parseInt(slTempo.value, 10);
  visual.params.tempo = ms;
  valTempo.textContent = String(ms);
  audio.setTempo(ms);
});

chkWireframe.addEventListener("change", () => {
  visual.params.wireframe = chkWireframe.checked;
});

// Mini spectrum renderer
function drawSpectrum(spec) {
  const w = specCanvas.width;
  const h = specCanvas.height;
  specCtx.clearRect(0, 0, w, h);

  const bars = 28;
  const gap = 3;
  const barW = (w - gap * (bars + 1)) / bars;

  for (let i = 0; i < bars; i++) {
    const v = (spec[i] || 0) / 255;
    const bh = Math.max(3, v * (h - 10));
    const x = gap + i * (barW + gap);
    const y = h - bh - 5;
    const grad = specCtx.createLinearGradient(0, y, 0, h);
    grad.addColorStop(0, "#38bdf8");
    grad.addColorStop(1, "#c084fc");
    specCtx.fillStyle = grad;
    specCtx.fillRect(x, y, barW, bh);
  }
}

// Main render loop
let lastTime = performance.now();
let frames = 0;
let fpsTimer = 0;

function animate(now) {
  requestAnimationFrame(animate);
  const dt = Math.min(0.05, (now - lastTime) / 1000);
  lastTime = now;

  frames++;
  fpsTimer += dt;
  if (fpsTimer >= 0.5) {
    fpsBadge.textContent = `${Math.round(frames / fpsTimer)} FPS`;
    frames = 0;
    fpsTimer = 0;
  }

  const levels = audio.getLevels(dt);
  visual.update(dt, levels);
  drawSpectrum(levels.spectrum);
}

applyLanguage(currentLang);
syncSlidersFromParams();
requestAnimationFrame(animate);
