/**
 * Generative Web Audio API synth mirroring our Max 9 MSP patch:
 * - D-minor pentatonic/Dorian step sequencer
 * - Voice 1: 2-op FM Crystal Pluck + stereo ping-pong delay
 * - Voice 2: Deep Sub-Bass pulse
 * - Voice 3: Atmospheric detuned Saw Drone Pad with LFO low-pass filter
 * - Dual AnalyserNodes for sub-bass & FM reactivity (equivalent to peakamp~)
 */

const SCALE_MIDI = [38, 45, 48, 50, 53, 57, 60, 62];

function mtof(midi) {
  return 440 * Math.pow(2, (midi - 69) / 12);
}

export class GenerativeAudioEngine {
  constructor() {
    this.ctx = null;
    this.running = false;
    this.tempoMs = 220;
    this._timerId = null;

    this.masterGain = null;
    this.subBus = null;
    this.fmBus = null;
    this.subAnalyser = null;
    this.fmAnalyser = null;
    this.masterAnalyser = null;

    this._subBuf = new Float32Array(1024);
    this._fmBuf = new Float32Array(1024);
    this._specBuf = new Uint8Array(64);

    this.padNodes = [];
    this.smoothSub = 0;
    this.smoothFm = 0;
  }

  _initContext() {
    if (this.ctx) return;
    const AudioCtx = window.AudioContext || window.webkitAudioContext;
    this.ctx = new AudioCtx();

    // Master limiter / compressor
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
    this.masterAnalyser.smoothingTimeConstant = 0.8;

    this.masterGain.connect(comp);
    comp.connect(this.masterAnalyser);
    this.masterAnalyser.connect(this.ctx.destination);

    // Sub-Bass bus + analyser (1024 samples ~= 21 ms, spans full sub-bass cycle to prevent RMS flicker)
    this.subBus = this.ctx.createGain();
    this.subBus.gain.value = 0.72;
    this.subAnalyser = this.ctx.createAnalyser();
    this.subAnalyser.fftSize = 1024;
    this.subBus.connect(this.subAnalyser);
    this.subAnalyser.connect(this.masterGain);

    // FM Pluck bus + analyser + stereo ping-pong delay
    this.fmBus = this.ctx.createGain();
    this.fmBus.gain.value = 0.55;
    this.fmAnalyser = this.ctx.createAnalyser();
    this.fmAnalyser.fftSize = 1024;
    this.fmBus.connect(this.fmAnalyser);
    this.fmAnalyser.connect(this.masterGain);

    // Stereo ping-pong delay
    const delayL = this.ctx.createDelay(1.5);
    const delayR = this.ctx.createDelay(1.5);
    delayL.delayTime.value = 0.33;
    delayR.delayTime.value = 0.495;

    const fbL = this.ctx.createGain();
    const fbR = this.ctx.createGain();
    fbL.gain.value = 0.38;
    fbR.gain.value = 0.34;

    const panL = this.ctx.createStereoPanner();
    const panR = this.ctx.createStereoPanner();
    panL.pan.value = -0.65;
    panR.pan.value = 0.65;

    this.fmBus.connect(delayL);
    delayL.connect(fbL);
    fbL.connect(delayR);
    delayR.connect(fbR);
    fbR.connect(delayL);

    delayL.connect(panL);
    delayR.connect(panR);
    panL.connect(this.masterGain);
    panR.connect(this.masterGain);

    // Continuous Atmospheric Drone Pad (detuned saws -> LFO lowpass)
    const saw1 = this.ctx.createOscillator();
    const saw2 = this.ctx.createOscillator();
    saw1.type = "sawtooth";
    saw2.type = "sawtooth";
    saw1.frequency.value = 73.42;  // D2
    saw2.frequency.value = 110.25; // A2 slightly detuned

    const padFilter = this.ctx.createBiquadFilter();
    padFilter.type = "lowpass";
    padFilter.frequency.value = 520;
    padFilter.Q.value = 3.2;

    const lfo = this.ctx.createOscillator();
    const lfoGain = this.ctx.createGain();
    lfo.type = "sine";
    lfo.frequency.value = 0.09;
    lfoGain.gain.value = 380;
    lfo.connect(lfoGain);
    lfoGain.connect(padFilter.frequency);

    const padGain = this.ctx.createGain();
    padGain.gain.value = 0.14;

    saw1.connect(padFilter);
    saw2.connect(padFilter);
    padFilter.connect(padGain);
    padGain.connect(this.masterGain);

    saw1.start();
    saw2.start();
    lfo.start();
    this.padNodes = [saw1, saw2, lfo];
  }

  _triggerStep() {
    if (!this.running || !this.ctx) return;
    const now = this.ctx.currentTime;
    const midi = SCALE_MIDI[Math.floor(Math.random() * SCALE_MIDI.length)];
    const freq = mtof(midi);

    // --- Voice 1: FM Crystal Pluck ---
    const mod = this.ctx.createOscillator();
    const modGain = this.ctx.createGain();
    const car = this.ctx.createOscillator();
    const vca = this.ctx.createGain();

    mod.type = "sine";
    car.type = "sine";
    mod.frequency.setValueAtTime(freq * 2.0, now);
    car.frequency.setValueAtTime(freq, now);

    modGain.gain.setValueAtTime(160, now);
    modGain.gain.exponentialRampToValueAtTime(10, now + 0.24);

    vca.gain.setValueAtTime(0.0001, now);
    vca.gain.linearRampToValueAtTime(0.38, now + 0.008);
    vca.gain.exponentialRampToValueAtTime(0.0001, now + 0.34);

    mod.connect(modGain);
    modGain.connect(car.frequency);
    car.connect(vca);
    vca.connect(this.fmBus);

    mod.start(now);
    car.start(now);
    mod.stop(now + 0.36);
    car.stop(now + 0.36);

    // --- Voice 2: Deep Sub-Bass ---
    const sub = this.ctx.createOscillator();
    const subVca = this.ctx.createGain();
    sub.type = "sine";
    sub.frequency.setValueAtTime(freq * 0.5, now);

    subVca.gain.setValueAtTime(0.0001, now);
    subVca.gain.linearRampToValueAtTime(0.5, now + 0.014);
    subVca.gain.exponentialRampToValueAtTime(0.001, now + 0.38);

    sub.connect(subVca);
    subVca.connect(this.subBus);

    sub.start(now);
    sub.stop(now + 0.4);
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
      // Gentle idle fade-out when audio is stopped
      const decay = Math.exp(-safeDt * 4.5);
      this.smoothSub *= decay;
      this.smoothFm *= decay;
      this._specBuf.fill(0);
      return { sub: this.smoothSub, fm: this.smoothFm, spectrum: this._specBuf };
    }
    const rawSub = Math.tanh(this._rms(this.subAnalyser, this._subBuf) * 2.8);
    const rawFm = Math.tanh(this._rms(this.fmAnalyser, this._fmBuf) * 3.2);

    // Frame-rate-independent liquid smoothing (prevents frame-to-frame twitching)
    const subAlpha = 1 - Math.exp(-safeDt * (rawSub > this.smoothSub ? 7.5 : 3.2));
    const fmAlpha = 1 - Math.exp(-safeDt * (rawFm > this.smoothFm ? 9.0 : 3.6));
    this.smoothSub += (rawSub - this.smoothSub) * subAlpha;
    this.smoothFm += (rawFm - this.smoothFm) * fmAlpha;

    this.masterAnalyser.getByteFrequencyData(this._specBuf);
    return { sub: this.smoothSub, fm: this.smoothFm, spectrum: this._specBuf };
  }
}
