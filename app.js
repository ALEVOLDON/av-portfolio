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
const brandLed = document.getElementById("brandLed");
const fpsBadge = document.getElementById("fpsBadge");
const dockCollapseBtn = document.getElementById("dockCollapseBtn");
const dockBody = document.getElementById("dockBody");
const sceneSelect = document.getElementById("sceneSelect");
const trackSelect = document.getElementById("trackSelect");
const rnboPanel = document.getElementById("rnboPanel");
const rnboModeBadge = document.getElementById("rnboModeBadge");
const slRnboFreq = document.getElementById("slRnboFreq");
const slRnboCutoff = document.getElementById("slRnboCutoff");
const slRnboGain = document.getElementById("slRnboGain");
const valRnboFreq = document.getElementById("valRnboFreq");
const valRnboCutoff = document.getElementById("valRnboCutoff");
const valRnboGain = document.getElementById("valRnboGain");

const slWaveFreq = document.getElementById("slWaveFreq");
const slTwist = document.getElementById("slTwist");
const slDimples = document.getElementById("slDimples");
const slRoughness = document.getElementById("slRoughness");
const slTempo = document.getElementById("slTempo");
const chkWireframe = document.getElementById("chkWireframe");
const chkBloom = document.getElementById("chkBloom");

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
  if (chkBloom) chkBloom.checked = Boolean(p.bloom);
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
    syncRnboPanelVisibility(PRESETS[key].track);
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
  if (brandLed) brandLed.classList.toggle("active", audio.running);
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

  document.querySelectorAll("[data-i18n-aria]").forEach((el) => {
    const key = el.dataset.i18nAria;
    if (dict[key] !== undefined) el.setAttribute("aria-label", dict[key]);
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

// Dock collapse (start collapsed on mobile so hero copy & 3D scene stay unobstructed)
function setDockCollapsed(collapsed) {
  dockBody.classList.toggle("collapsed", collapsed);
  dockCollapseBtn.textContent = collapsed ? "+" : "−";
}

if (window.innerWidth <= 860) {
  setDockCollapsed(true);
}

dockCollapseBtn.addEventListener("click", (e) => {
  e.stopPropagation();
  setDockCollapsed(!dockBody.classList.contains("collapsed"));
});

const dockHeader = dockCollapseBtn.closest(".dock-header");
if (dockHeader) {
  dockHeader.style.cursor = "pointer";
  dockHeader.addEventListener("click", () => {
    setDockCollapsed(!dockBody.classList.contains("collapsed"));
  });
}

function syncRnboPanelVisibility(trackId) {
  if (!rnboPanel) return;
  rnboPanel.classList.toggle("hidden", trackId !== "rnbo_wasm");
}

audio.onRnboStatusChange = (status) => {
  if (!rnboModeBadge) return;
  if (status === "wasm") rnboModeBadge.textContent = "WASM LIVE";
  else if (status === "worklet") rnboModeBadge.textContent = "WORKLET DSP";
  else rnboModeBadge.textContent = "DSP MIRROR";
};

// Scene dropdown selector
if (sceneSelect) {
  sceneSelect.addEventListener("change", () => selectPreset(sceneSelect.value));
}

// Melody / track dropdown selector
if (trackSelect) {
  trackSelect.addEventListener("change", () => {
    audio.setTrack(trackSelect.value);
    syncRnboPanelVisibility(trackSelect.value);
  });
}

if (slRnboFreq) {
  slRnboFreq.addEventListener("input", () => {
    const v = parseFloat(slRnboFreq.value);
    valRnboFreq.textContent = String(v);
    audio.setRnboParam("base_freq", v);
  });
}

if (slRnboCutoff) {
  slRnboCutoff.addEventListener("input", () => {
    const v = parseFloat(slRnboCutoff.value);
    valRnboCutoff.textContent = String(v);
    audio.setRnboParam("cutoff", v);
  });
}

if (slRnboGain) {
  slRnboGain.addEventListener("input", () => {
    const v = parseFloat(slRnboGain.value);
    valRnboGain.textContent = v.toFixed(2);
    audio.setRnboParam("gain", v);
  });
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

// Guide / Manual tabs
document.querySelectorAll(".manual-tab").forEach((tab) => {
  tab.addEventListener("click", () => {
    const target = tab.dataset.tab;
    document.querySelectorAll(".manual-tab").forEach((t) => {
      t.classList.toggle("active", t === tab);
    });
    document.querySelectorAll(".manual-panel").forEach((panel) => {
      panel.classList.toggle("active", panel.dataset.panel === target);
    });
  });
});

// Spacebar shortcut to toggle audio (ignored while interacting with form controls)
window.addEventListener("keydown", (e) => {
  if (e.code !== "Space") return;
  const tag = document.activeElement?.tagName;
  if (tag === "INPUT" || tag === "SELECT" || tag === "TEXTAREA" || tag === "BUTTON") return;
  e.preventDefault();
  audioToggleBtn.click();
});

// Portfolio cards "Load to Stage" buttons
document.querySelectorAll("[data-load-preset]").forEach((btn) => {
  btn.addEventListener("click", () => {
    selectPreset(btn.dataset.loadPreset);
    if (btn.dataset.loadTrack) {
      audio.setTrack(btn.dataset.loadTrack);
      if (trackSelect) trackSelect.value = btn.dataset.loadTrack;
      syncRnboPanelVisibility(btn.dataset.loadTrack);
    } else if (trackSelect) {
      syncRnboPanelVisibility(trackSelect.value);
    }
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

if (chkBloom) {
  chkBloom.addEventListener("change", () => {
    visual.params.bloom = chkBloom.checked;
  });
}

// Hardware oscilloscope renderer (Max scope~ aesthetic)
function drawScope(waveform, spec) {
  const w = specCanvas.width;
  const h = specCanvas.height;
  const mid = h * 0.5;
  specCtx.clearRect(0, 0, w, h);

  // Subtle center reference hairline & ticks
  specCtx.strokeStyle = "rgba(255, 255, 255, 0.10)";
  specCtx.lineWidth = 1;
  specCtx.beginPath();
  specCtx.moveTo(0, mid);
  specCtx.lineTo(w, mid);
  for (let x = 22; x < w; x += 44) {
    specCtx.moveTo(x, mid - 3);
    specCtx.lineTo(x, mid + 3);
  }
  specCtx.stroke();

  // Faint 1px monochrome spectrum ticks in background
  const bars = 32;
  const step = w / bars;
  specCtx.fillStyle = "rgba(255, 255, 255, 0.14)";
  for (let i = 0; i < bars; i++) {
    const v = (spec[i] || 0) / 255;
    if (v > 0.02) {
      const bh = v * (h - 4);
      specCtx.fillRect(Math.floor(i * step) + 2, h - bh, 1, bh);
    }
  }

  // Crisp 1px live oscilloscope trace
  specCtx.strokeStyle = audio.running ? "rgba(244, 244, 245, 0.92)" : "rgba(244, 244, 245, 0.28)";
  specCtx.lineWidth = 1.2;
  specCtx.beginPath();
  const len = waveform ? waveform.length : 0;
  for (let i = 0; i < len; i++) {
    const x = (i / (len - 1)) * w;
    const y = mid + waveform[i] * (mid - 3) * 1.65;
    if (i === 0) specCtx.moveTo(x, y);
    else specCtx.lineTo(x, y);
  }
  specCtx.stroke();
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
  drawScope(levels.waveform, levels.spectrum);
}

applyLanguage(currentLang);
syncSlidersFromParams();
requestAnimationFrame(animate);
