/**
 * Multi-track Generative Web Audio API synth mirroring our Max 9 MSP patches:
 * 6 selectable musical tracks with distinct scales, progressions, voices & pads:
 * - crystal_fm: D Dorian FM crystal plucks + stereo ping-pong delay (jitter_geom_av)
 * - kinetic_arp: C Minor driving synthwave bass + arp + kick (jitter_kinetic_av)
 * - obsidian_dub: F Minor deep dub chord stabs + filtered delay + sub (obsidian_torus / swarm)
 * - liquid_ambient: A Minor lush evolving ambient drone + glass harmonics (liquid_gold / organic_matter)
 * - cosmic_particles: E Lydian dreamy bell arpeggios + floating drone (particle_field / pointcloud)
 * - cyber_glitch: D Phrygian dark acid bass + metallic FM percussion (terrain_04 / vsynth_03 / glitch)
 */

import { loadRnboDevice } from "./rnbo-loader.js";

function mtof(midi) {
  return 440 * Math.pow(2, (midi - 69) / 12);
}

export const TRACKS = {
  crystal_fm: {
    id: "crystal_fm",
    padNotes: [38, 45], // D2, A2
    padCutoff: 520,
    delayL: 0.33,
    delayR: 0.495,
    bassPattern: [38, 38, 45, 38, 48, 45, 50, 45],
    leadPattern: [50, 53, 57, 60, 62, 60, 57, 53, 50, 57, 62, 65, 62, 60, 57, 53],
  },
  kinetic_arp: {
    id: "kinetic_arp",
    padNotes: [36, 43], // C2, G2
    padCutoff: 640,
    delayL: 0.24,
    delayR: 0.36,
    // Directly inspired by build_kinetic_av.py
    bassPattern: [36, 36, 36, 36, 41, 41, 41, 41, 39, 39, 39, 39, 43, 43, 34, 34],
    leadPattern: [60, 67, 63, 70, 67, 72, 63, 67],
  },
  obsidian_dub: {
    id: "obsidian_dub",
    padNotes: [41, 48], // F2, C3
    padCutoff: 380,
    delayL: 0.375,
    delayR: 0.5,
    bassPattern: [41, 0, 41, 0, 44, 0, 39, 0, 41, 0, 0, 41, 46, 0, 44, 0],
    chordPattern: [
      [53, 56, 60, 63], // Fm7
      null,
      null,
      [53, 56, 60, 63],
      null,
      null,
      [51, 55, 58, 63], // Eb6/9
      null,
    ],
  },
  liquid_ambient: {
    id: "liquid_ambient",
    padNotes: [45, 52], // A2, E3
    padCutoff: 440,
    delayL: 0.48,
    delayR: 0.72,
    bassPattern: [33, 0, 0, 0, 36, 0, 0, 0, 38, 0, 0, 0, 40, 0, 0, 0],
    leadPattern: [64, 0, 69, 72, 0, 76, 0, 71, 67, 0, 72, 0, 74, 0, 69, 0],
  },
  cosmic_particles: {
    id: "cosmic_particles",
    padNotes: [40, 47], // E2, B2
    padCutoff: 580,
    delayL: 0.31,
    delayR: 0.465,
    bassPattern: [40, 0, 40, 47, 42, 0, 44, 0],
    leadPattern: [64, 68, 71, 74, 76, 74, 71, 68, 66, 71, 74, 78, 76, 71, 68, 64],
  },
  cyber_glitch: {
    id: "cyber_glitch",
    padNotes: [38, 39], // D2, Eb2 (Phrygian tension)
    padCutoff: 700,
    delayL: 0.19,
    delayR: 0.285,
    bassPattern: [38, 38, 39, 38, 45, 38, 44, 39, 38, 50, 38, 39, 43, 41, 39, 38],
    leadPattern: [62, 0, 63, 69, 0, 62, 70, 0, 65, 63, 0, 62, 69, 63, 62, 0],
  },
  rnbo_wasm: {
    id: "rnbo_wasm",
    padNotes: [33, 40], // A1 (55 Hz), E2
    padCutoff: 420,
    delayL: 0.18, // 7938 samples @ 44.1kHz
    delayR: 0.27, // 11907 samples @ 44.1kHz
    bassPattern: [33],
    leadPattern: [40],
  },
};

export class GenerativeAudioEngine {
  constructor() {
    this.ctx = null;
    this.running = false;
    this.tempoMs = 220;
    this.currentTrack = "crystal_fm";
    this.stepIndex = 0;
    this._timerId = null;

    this.masterGain = null;
    this.subBus = null;
    this.fmBus = null;
    this.subAnalyser = null;
    this.fmAnalyser = null;
    this.masterAnalyser = null;
    this.delayL = null;
    this.delayR = null;
    this.padOsc1 = null;
    this.padOsc2 = null;
    this.padFilter = null;

    this._subBuf = new Float32Array(1024);
    this._fmBuf = new Float32Array(1024);
    this._specBuf = new Uint8Array(64);
    this._waveBuf = new Float32Array(128);

    this.smoothSub = 0;
    this.smoothFm = 0;

    // Optional Cycling '74 RNBO WebAssembly device or native AudioWorklet DSP (rnbo_av_synth.rnbopat)
    this.rnboDevice = null;
    this.rnboSetParam = null;
    this.workletNode = null;
    this.workletLoaded = false;
    this.padGainNode = null;
    this.rnboMode = false;
    this.rnboSource = "off"; // "off" | "wasm" | "worklet" | "mirror"
    this.rnboParams = {
      base_freq: 55,
      cutoff: 420,
      rate: 2.0,
      gain: 0.35,
    };
    this.rnboOutports = { amp: 0, low: 0, high: 0, pulse: 0 };
    this.onRnboStatusChange = null;
  }

  _initContext() {
    if (this.ctx) return;
    const AudioCtx = window.AudioContext || window.webkitAudioContext;
    this.ctx = new AudioCtx();

    const comp = this.ctx.createDynamicsCompressor();
    comp.threshold.value = -10;
    comp.knee.value = 18;
    comp.ratio.value = 6;
    comp.attack.value = 0.005;
    comp.release.value = 0.15;

    this.masterGain = this.ctx.createGain();
    this.masterGain.gain.value = 0.0001;

    this.masterAnalyser = this.ctx.createAnalyser();
    this.masterAnalyser.fftSize = 128;
    this.masterAnalyser.smoothingTimeConstant = 0.82;

    this.masterGain.connect(comp);
    comp.connect(this.masterAnalyser);
    this.masterAnalyser.connect(this.ctx.destination);

    // Sub-Bass bus + analyser (1024 samples ~= 21 ms, spans full low-freq cycle)
    this.subBus = this.ctx.createGain();
    this.subBus.gain.value = 0.72;
    this.subAnalyser = this.ctx.createAnalyser();
    this.subAnalyser.fftSize = 1024;
    this.subBus.connect(this.subAnalyser);
    this.subAnalyser.connect(this.masterGain);

    // Lead / FM bus + analyser + stereo ping-pong delay
    this.fmBus = this.ctx.createGain();
    this.fmBus.gain.value = 0.55;
    this.fmAnalyser = this.ctx.createAnalyser();
    this.fmAnalyser.fftSize = 1024;
    this.fmBus.connect(this.fmAnalyser);
    this.fmAnalyser.connect(this.masterGain);

    const delayL = this.ctx.createDelay(1.5);
    const delayR = this.ctx.createDelay(1.5);
    const track = TRACKS[this.currentTrack];
    delayL.delayTime.value = track.delayL;
    delayR.delayTime.value = track.delayR;
    this.delayL = delayL;
    this.delayR = delayR;

    const fbL = this.ctx.createGain();
    const fbR = this.ctx.createGain();
    fbL.gain.value = 0.36;
    fbR.gain.value = 0.32;

    const delayFilt = this.ctx.createBiquadFilter();
    delayFilt.type = "lowpass";
    delayFilt.frequency.value = 2600;

    const panL = this.ctx.createStereoPanner();
    const panR = this.ctx.createStereoPanner();
    panL.pan.value = -0.65;
    panR.pan.value = 0.65;

    this.fmBus.connect(delayFilt);
    delayFilt.connect(delayL);
    delayL.connect(fbL);
    fbL.connect(delayR);
    delayR.connect(fbR);
    fbR.connect(delayL);

    delayL.connect(panL);
    delayR.connect(panR);
    panL.connect(this.masterGain);
    panR.connect(this.masterGain);

    // Continuous Atmospheric Drone Pad
    const saw1 = this.ctx.createOscillator();
    const saw2 = this.ctx.createOscillator();
    saw1.type = "sawtooth";
    saw2.type = "sawtooth";
    saw1.frequency.value = mtof(track.padNotes[0]);
    saw2.frequency.value = mtof(track.padNotes[1]) * 1.003;
    this.padOsc1 = saw1;
    this.padOsc2 = saw2;

    const padFilter = this.ctx.createBiquadFilter();
    padFilter.type = "lowpass";
    padFilter.frequency.value = track.padCutoff;
    padFilter.Q.value = 2.6;
    this.padFilter = padFilter;

    const lfo = this.ctx.createOscillator();
    const lfoGain = this.ctx.createGain();
    lfo.type = "sine";
    lfo.frequency.value = 0.08;
    lfoGain.gain.value = 260;
    lfo.connect(lfoGain);
    lfoGain.connect(padFilter.frequency);

    const padGain = this.ctx.createGain();
    padGain.gain.value = 0.13;
    this.padGainNode = padGain;

    saw1.connect(padFilter);
    saw2.connect(padFilter);
    padFilter.connect(padGain);
    padGain.connect(this.masterGain);

    saw1.start();
    saw2.start();
    lfo.start();
  }

  _setPadMuted(muted) {
    if (!this.ctx || !this.padGainNode) return;
    const now = this.ctx.currentTime;
    this.padGainNode.gain.setTargetAtTime(muted ? 0.0 : 0.13, now, 0.08);
  }

  async _enableWorkletDsp() {
    if (!this.ctx.audioWorklet) return false;
    try {
      if (!this.workletLoaded) {
        await this.ctx.audioWorklet.addModule("./rnbo/rnbo-av-worklet.js");
        this.workletLoaded = true;
      }
      if (!this.workletNode) {
        this.workletNode = new AudioWorkletNode(this.ctx, "rnbo-av-synth", {
          numberOfInputs: 0,
          numberOfOutputs: 1,
          outputChannelCount: [2],
        });
        this.workletNode.port.onmessage = (ev) => {
          const d = ev.data;
          if (!d) return;
          this.rnboOutports.amp = d.amp || 0;
          this.rnboOutports.low = d.low || 0;
          this.rnboOutports.high = d.high || 0;
          this.rnboOutports.pulse = d.pulse || 0;
        };
      }
      this.workletNode.connect(this.masterGain);
      this._setPadMuted(true);
      this.rnboMode = true;
      this.rnboSource = "worklet";
      this._syncAllRnboParams();
      if (this.onRnboStatusChange) this.onRnboStatusChange("worklet");
      return true;
    } catch (err) {
      console.warn("AudioWorklet fallback:", err);
      return false;
    }
  }

  async enableRnbo() {
    this._initContext();
    if (this.rnboDevice) {
      this.rnboMode = true;
      this.rnboSource = "wasm";
      this.rnboDevice.node.connect(this.subBus);
      this.rnboDevice.node.connect(this.fmBus);
      this._setPadMuted(true);
      this._syncAllRnboParams();
      if (this.onRnboStatusChange) this.onRnboStatusChange("wasm");
      return true;
    }
    const loaded = await loadRnboDevice(this.ctx, "./rnbo/manifest.json", (tag, val) => {
      if (tag in this.rnboOutports) {
        this.rnboOutports[tag] = Math.max(0, Math.min(1, val));
      }
    });
    if (loaded) {
      this.rnboDevice = loaded.device;
      this.rnboSetParam = loaded.setParam;
      this.rnboDevice.node.connect(this.subBus);
      this.rnboDevice.node.connect(this.fmBus);
      this._setPadMuted(true);
      this.rnboMode = true;
      this.rnboSource = "wasm";
      this._syncAllRnboParams();
      if (this.onRnboStatusChange) this.onRnboStatusChange("wasm");
      return true;
    }

    // No compiled patch.export.json present -> run sample-accurate AudioWorklet DSP
    const workletOk = await this._enableWorkletDsp();
    if (workletOk) return true;

    // Ultimate fallback if AudioWorklet is unavailable
    this.rnboMode = false;
    this.rnboSource = "mirror";
    this._setPadMuted(false);
    this._applyRnboMirrorDrone();
    if (this.onRnboStatusChange) this.onRnboStatusChange("mirror");
    return false;
  }

  _syncAllRnboParams() {
    if (this.rnboSource === "wasm" && this.rnboSetParam) {
      for (const [k, v] of Object.entries(this.rnboParams)) {
        this.rnboSetParam(k, v);
      }
    } else if (this.rnboSource === "worklet" && this.workletNode && this.ctx) {
      const now = this.ctx.currentTime;
      for (const [k, v] of Object.entries(this.rnboParams)) {
        const param = this.workletNode.parameters.get(k);
        if (param) param.setTargetAtTime(v, now, 0.03);
      }
    }
  }

  _applyRnboMirrorDrone() {
    if (!this.ctx || !this.padOsc1 || !this.padOsc2) return;
    const now = this.ctx.currentTime;
    const f = this.rnboParams.base_freq;
    this.padOsc1.frequency.setTargetAtTime(f, now, 0.12);
    this.padOsc2.frequency.setTargetAtTime(f + 0.35, now, 0.12);
    this.padFilter.frequency.setTargetAtTime(this.rnboParams.cutoff, now, 0.12);
    this.delayL.delayTime.setTargetAtTime(0.18, now, 0.1);
    this.delayR.delayTime.setTargetAtTime(0.27, now, 0.1);
  }

  setRnboParam(name, value) {
    if (!(name in this.rnboParams)) return;
    this.rnboParams[name] = Number(value);
    if (this.rnboSource === "wasm" && this.rnboSetParam) {
      this.rnboSetParam(name, this.rnboParams[name]);
    } else if (this.rnboSource === "worklet" && this.workletNode && this.ctx) {
      const param = this.workletNode.parameters.get(name);
      if (param) param.setTargetAtTime(this.rnboParams[name], this.ctx.currentTime, 0.03);
    } else if (this.currentTrack === "rnbo_wasm") {
      this._applyRnboMirrorDrone();
      if (name === "rate") {
        this.setTempo(Math.round(1000 / Math.max(0.25, this.rnboParams.rate)));
      }
    }
  }

  disableRnbo() {
    this.rnboMode = false;
    this.rnboSource = "off";
    this._setPadMuted(false);
    if (this.rnboDevice) {
      try {
        this.rnboDevice.node.disconnect();
      } catch {
        // already disconnected
      }
    }
    if (this.workletNode) {
      try {
        this.workletNode.disconnect();
      } catch {
        // already disconnected
      }
    }
    if (this.onRnboStatusChange) this.onRnboStatusChange("off");
  }

  setTrack(trackId) {
    if (trackId === "rnbo_wasm") {
      this.currentTrack = "rnbo_wasm";
      this.stepIndex = 0;
      this.enableRnbo();
      return;
    }
    this.disableRnbo();
    if (!TRACKS[trackId]) return;
    this.currentTrack = trackId;
    this.stepIndex = 0;

    if (this.ctx && this.padOsc1 && this.padOsc2) {
      const now = this.ctx.currentTime;
      const track = TRACKS[trackId];
      this.padOsc1.frequency.setTargetAtTime(mtof(track.padNotes[0]), now, 0.25);
      this.padOsc2.frequency.setTargetAtTime(mtof(track.padNotes[1]) * 1.003, now, 0.25);
      this.padFilter.frequency.setTargetAtTime(track.padCutoff, now, 0.25);
      this.delayL.delayTime.setTargetAtTime(track.delayL, now, 0.15);
      this.delayR.delayTime.setTargetAtTime(track.delayR, now, 0.15);
    }
  }

  _playSub(freq, now, dur = 0.36, gainAmt = 0.45, type = "sine") {
    const osc = this.ctx.createOscillator();
    const vca = this.ctx.createGain();
    osc.type = type;
    osc.frequency.setValueAtTime(freq, now);

    if (type === "sawtooth") {
      const flt = this.ctx.createBiquadFilter();
      flt.type = "lowpass";
      flt.frequency.setValueAtTime(freq * 6, now);
      flt.frequency.exponentialRampToValueAtTime(Math.max(90, freq * 1.4), now + dur);
      flt.Q.value = 4.0;
      osc.connect(flt);
      flt.connect(vca);
    } else {
      osc.connect(vca);
    }

    vca.gain.setValueAtTime(0.0001, now);
    vca.gain.linearRampToValueAtTime(gainAmt, now + 0.018);
    vca.gain.exponentialRampToValueAtTime(0.0008, now + dur);

    vca.connect(this.subBus);
    osc.start(now);
    osc.stop(now + dur + 0.02);
  }

  _playKick(now) {
    const osc = this.ctx.createOscillator();
    const vca = this.ctx.createGain();
    osc.type = "sine";
    osc.frequency.setValueAtTime(145, now);
    osc.frequency.exponentialRampToValueAtTime(42, now + 0.09);

    vca.gain.setValueAtTime(0.0001, now);
    vca.gain.linearRampToValueAtTime(0.52, now + 0.006);
    vca.gain.exponentialRampToValueAtTime(0.001, now + 0.22);

    osc.connect(vca);
    vca.connect(this.subBus);
    osc.start(now);
    osc.stop(now + 0.24);
  }

  _playFmPluck(freq, now, { ratio = 2.0, modAmt = 150, dur = 0.35, gainAmt = 0.34, attack = 0.012 } = {}) {
    const mod = this.ctx.createOscillator();
    const modGain = this.ctx.createGain();
    const car = this.ctx.createOscillator();
    const vca = this.ctx.createGain();

    mod.type = "sine";
    car.type = "sine";
    mod.frequency.setValueAtTime(freq * ratio, now);
    car.frequency.setValueAtTime(freq, now);

    modGain.gain.setValueAtTime(modAmt, now);
    modGain.gain.exponentialRampToValueAtTime(8, now + dur * 0.7);

    vca.gain.setValueAtTime(0.0001, now);
    vca.gain.linearRampToValueAtTime(gainAmt, now + attack);
    vca.gain.exponentialRampToValueAtTime(0.0001, now + dur);

    mod.connect(modGain);
    modGain.connect(car.frequency);
    car.connect(vca);
    vca.connect(this.fmBus);

    mod.start(now);
    car.start(now);
    mod.stop(now + dur + 0.02);
    car.stop(now + dur + 0.02);
  }

  _playDubChord(notes, now) {
    const flt = this.ctx.createBiquadFilter();
    flt.type = "lowpass";
    flt.frequency.setValueAtTime(1900, now);
    flt.frequency.exponentialRampToValueAtTime(260, now + 0.34);
    flt.Q.value = 3.8;

    const vca = this.ctx.createGain();
    vca.gain.setValueAtTime(0.0001, now);
    vca.gain.linearRampToValueAtTime(0.22, now + 0.015);
    vca.gain.exponentialRampToValueAtTime(0.0005, now + 0.42);

    flt.connect(vca);
    vca.connect(this.fmBus);

    for (const midi of notes) {
      const osc = this.ctx.createOscillator();
      osc.type = "sawtooth";
      osc.frequency.setValueAtTime(mtof(midi), now);
      osc.connect(flt);
      osc.start(now);
      osc.stop(now + 0.45);
    }
  }

  _triggerStep() {
    if (!this.running || !this.ctx || this.rnboMode) return;
    const now = this.ctx.currentTime;
    const track = TRACKS[this.currentTrack] || TRACKS.crystal_fm;
    const step = this.stepIndex++;

    if (track.id === "crystal_fm") {
      const lead = track.leadPattern[step % track.leadPattern.length];
      const bass = track.bassPattern[step % track.bassPattern.length];
      this._playFmPluck(mtof(lead), now, { ratio: 2.0, modAmt: 140, dur: 0.36, gainAmt: 0.34 });
      if (step % 2 === 0) this._playSub(mtof(bass), now, 0.42, 0.44, "sine");
    } else if (track.id === "kinetic_arp") {
      const bass = track.bassPattern[step % track.bassPattern.length];
      const arp = track.leadPattern[step % track.leadPattern.length];
      if (step % 4 === 0) this._playKick(now);
      this._playSub(mtof(bass), now, 0.22, 0.34, "sawtooth");
      this._playFmPluck(mtof(arp), now, { ratio: 1.5, modAmt: 95, dur: 0.24, gainAmt: 0.28, attack: 0.008 });
    } else if (track.id === "obsidian_dub") {
      const bass = track.bassPattern[step % track.bassPattern.length];
      const chord = track.chordPattern[step % track.chordPattern.length];
      if (step % 4 === 0) this._playKick(now);
      if (bass) this._playSub(mtof(bass), now, 0.48, 0.48, "sine");
      if (chord) this._playDubChord(chord, now);
    } else if (track.id === "liquid_ambient") {
      const bass = track.bassPattern[step % track.bassPattern.length];
      const note = track.leadPattern[step % track.leadPattern.length];
      if (bass) this._playSub(mtof(bass), now, 1.1, 0.38, "sine");
      if (note) {
        this._playFmPluck(mtof(note), now, { ratio: 3.0, modAmt: 45, dur: 0.95, gainAmt: 0.24, attack: 0.08 });
      }
    } else if (track.id === "cosmic_particles") {
      const bass = track.bassPattern[step % track.bassPattern.length];
      const bell = track.leadPattern[step % track.leadPattern.length];
      if (bass) this._playSub(mtof(bass), now, 0.55, 0.38, "sine");
      this._playFmPluck(mtof(bell), now, { ratio: 2.5, modAmt: 110, dur: 0.52, gainAmt: 0.26, attack: 0.02 });
    } else if (track.id === "cyber_glitch") {
      const bass = track.bassPattern[step % track.bassPattern.length];
      const lead = track.leadPattern[step % track.leadPattern.length];
      if (step % 4 === 0) this._playKick(now);
      this._playSub(mtof(bass), now, 0.19, 0.36, "sawtooth");
      if (lead) {
        this._playFmPluck(mtof(lead), now, { ratio: 3.5, modAmt: 220, dur: 0.16, gainAmt: 0.26, attack: 0.005 });
      }
    } else if (track.id === "rnbo_wasm") {
      // Faithful Web Audio mirror of rnbo_av_synth.rnbopat (base_freq * 1.5 harmonic pulse + sub drone)
      const f = this.rnboParams.base_freq;
      const g = Math.max(0.05, this.rnboParams.gain);
      this._playSub(f, now, 0.55, g * 0.85, "sine");
      this._playFmPluck(f * 1.5, now, {
        ratio: 2.0,
        modAmt: Math.min(260, this.rnboParams.cutoff * 0.12),
        dur: 0.32,
        gainAmt: g * 0.72,
        attack: 0.01,
      });
    }
  }

  _scheduleLoop() {
    if (this._timerId) clearInterval(this._timerId);
    this._timerId = setInterval(() => this._triggerStep(), this.tempoMs);
  }

  async start() {
    this._initContext();
    if (this.ctx.state === "suspended") {
      await this.ctx.resume();
    }
    const now = this.ctx.currentTime;
    this.masterGain.gain.cancelScheduledValues(now);
    this.masterGain.gain.setValueAtTime(Math.max(0.0001, this.masterGain.gain.value), now);
    this.masterGain.gain.linearRampToValueAtTime(0.65, now + 0.25);

    this.running = true;
    this.stepIndex = 0;
    this._triggerStep();
    this._scheduleLoop();
  }

  stop() {
    this.running = false;
    if (this._timerId) {
      clearInterval(this._timerId);
      this._timerId = null;
    }
    if (this.ctx && this.masterGain) {
      const now = this.ctx.currentTime;
      this.masterGain.gain.cancelScheduledValues(now);
      this.masterGain.gain.setValueAtTime(this.masterGain.gain.value, now);
      this.masterGain.gain.linearRampToValueAtTime(0.0001, now + 0.2);
    }
  }

  setTempo(ms) {
    this.tempoMs = Math.max(90, Math.min(600, ms));
    if (this.rnboMode) {
      const hz = Math.max(0.25, Math.min(12, 1000 / this.tempoMs));
      this.setRnboParam("rate", hz);
    }
    if (this.running) {
      this._scheduleLoop();
    }
  }

  _rms(analyser, buf) {
    analyser.getFloatTimeDomainData(buf);
    let sum = 0;
    for (let i = 0; i < buf.length; i++) {
      sum += buf[i] * buf[i];
    }
    return Math.sqrt(sum / buf.length);
  }

  getLevels(dt = 1 / 60) {
    const safeDt = Math.min(0.05, Math.max(0.001, dt));
    if (!this.running || !this.subAnalyser) {
      const decay = Math.exp(-safeDt * 4.5);
      this.smoothSub *= decay;
      this.smoothFm *= decay;
      this._specBuf.fill(0);
      this._waveBuf.fill(0);
      return { sub: this.smoothSub, fm: this.smoothFm, spectrum: this._specBuf, waveform: this._waveBuf };
    }
    const rawSub = this.rnboMode
      ? Math.tanh(this.rnboOutports.low * 2.2 + this._rms(this.subAnalyser, this._subBuf) * 1.4)
      : Math.tanh(this._rms(this.subAnalyser, this._subBuf) * 2.5);
    const rawFm = this.rnboMode
      ? Math.tanh(this.rnboOutports.high * 2.4 + this.rnboOutports.pulse * 0.8)
      : Math.tanh(this._rms(this.fmAnalyser, this._fmBuf) * 2.8);

    const subAlpha = 1 - Math.exp(-safeDt * (rawSub > this.smoothSub ? 6.0 : 2.8));
    const fmAlpha = 1 - Math.exp(-safeDt * (rawFm > this.smoothFm ? 7.0 : 3.2));
    this.smoothSub += (rawSub - this.smoothSub) * subAlpha;
    this.smoothFm += (rawFm - this.smoothFm) * fmAlpha;

    this.masterAnalyser.getByteFrequencyData(this._specBuf);
    this.masterAnalyser.getFloatTimeDomainData(this._waveBuf);
    return { sub: this.smoothSub, fm: this.smoothFm, spectrum: this._specBuf, waveform: this._waveBuf };
  }
}
