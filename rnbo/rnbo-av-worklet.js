/**
 * Sample-accurate AudioWorkletProcessor reproducing `rnbo_av_synth.rnbopat` DSP:
 * - Sub/Bass Drone: cycle~(base_freq) + detuned saw~(base_freq + 0.35 Hz) -> lores~ (LFO 0.11 Hz + cutoff)
 * - Harmonic Pulse: phasor~(rate) -> (1 - ph)^3 envelope -> saw~(base_freq * 1.5) -> svf~
 * - Stereo Space: dual delay~ (7938 / 11907 samples @ 44.1 kHz) with 0.35 feedback -> tanh~ saturation
 * - 60 Hz Modulation Bus (postMessage): { amp, low, high, pulse } via 220 Hz SVF split + onepole followers
 */

const TWO_PI = Math.PI * 2;

class RnboAvSynthProcessor extends AudioWorkletProcessor {
  static get parameterDescriptors() {
    return [
      { name: "base_freq", defaultValue: 55, minValue: 30, maxValue: 120, automationRate: "k-rate" },
      { name: "cutoff", defaultValue: 420, minValue: 80, maxValue: 4000, automationRate: "k-rate" },
      { name: "rate", defaultValue: 2.0, minValue: 0.25, maxValue: 12.0, automationRate: "k-rate" },
      { name: "gain", defaultValue: 0.35, minValue: 0.0, maxValue: 1.0, automationRate: "k-rate" },
    ];
  }

  constructor() {
    super();
    this.sr = sampleRate;
    this.invSr = 1 / this.sr;

    // Oscillator phases
    this.phSub = 0;
    this.phDetune = 0;
    this.phLfo = 0;
    this.phPulse = 0;
    this.phHarm = 0;

    // Drone lores~ (2-pole resonant lowpass state)
    this.droneLp = 0;
    this.droneBp = 0;

    // Harmonic pulse svf~ state
    this.harmLp = 0;
    this.harmBp = 0;

    // 220 Hz SVF crossover for av_low / av_high analysis
    this.splitLp = 0;
    this.splitBp = 0;

    // Onepole envelope followers (8 Hz, 10 Hz, 12 Hz)
    this.envAmp = 0;
    this.envLow = 0;
    this.envHigh = 0;
    this.envPulse = 0;
    this.cAmp = 1 - Math.exp((-TWO_PI * 8) * this.invSr);
    this.cLow = 1 - Math.exp((-TWO_PI * 10) * this.invSr);
    this.cHigh = 1 - Math.exp((-TWO_PI * 12) * this.invSr);

    // Stereo delay buffers scaled from 44.1 kHz (7938 and 11907 samples)
    const scale = this.sr / 44100;
    this.lenL = Math.max(128, Math.round(7938 * scale));
    this.lenR = Math.max(128, Math.round(11907 * scale));
    this.bufL = new Float32Array(this.lenL);
    this.bufR = new Float32Array(this.lenR);
    this.idxL = 0;
    this.idxR = 0;

    // ~60 Hz telemetry counter (metro 16 ms)
    this.busInterval = Math.max(128, Math.round(this.sr / 60));
    this.busCounter = 0;
  }

  process(_inputs, outputs, parameters) {
    const output = outputs[0];
    if (!output || output.length === 0) return true;

    const outL = output[0];
    const outR = output[1] || output[0];
    const blockLen = outL.length;

    const baseFreq = parameters.base_freq[0];
    const cutoffParam = parameters.cutoff[0];
    const rate = parameters.rate[0];
    const gain = parameters.gain[0];

    const sr = this.sr;
    const invSr = this.invSr;

    // Fixed 220 Hz SVF coefficients for av_low / av_high split
    const fSplit = Math.min(0.45, 2 * Math.sin((Math.PI * 220) * invSr));
    const qSplit = 1.4; // damping = 1 / Q (~0.71)

    for (let i = 0; i < blockLen; i++) {
      // 1. Sub/Bass Drone: cycle~(base_freq) + saw~(base_freq + 0.35)
      this.phSub = (this.phSub + baseFreq * invSr) % 1;
      this.phDetune = (this.phDetune + (baseFreq + 0.35) * invSr) % 1;
      this.phLfo = (this.phLfo + 0.11 * invSr) % 1;

      const subSine = Math.sin(this.phSub * TWO_PI);
      const detSaw = this.phDetune * 2 - 1;
      const droneRaw = subSine * 0.55 + detSaw * 0.38;

      const lfo = Math.sin(this.phLfo * TWO_PI);
      const modCutoff = Math.max(60, Math.min(sr * 0.35, cutoffParam + lfo * cutoffParam * 0.35));
      const fDrone = Math.min(0.85, 2 * Math.sin((Math.PI * modCutoff) * invSr));
      const droneHp = droneRaw - this.droneLp - 0.55 * this.droneBp;
      this.droneBp += fDrone * droneHp;
      this.droneLp += fDrone * this.droneBp;

      // 2. Harmonic Pulse: phasor~(rate) -> (1 - ph)^3 -> saw~(base_freq * 1.5) -> svf~
      this.phPulse = (this.phPulse + rate * invSr) % 1;
      const env = Math.pow(1 - this.phPulse, 3);

      this.phHarm = (this.phHarm + (baseFreq * 1.5) * invSr) % 1;
      const harmSaw = (this.phHarm * 2 - 1) * env * 0.65;

      const harmCut = Math.max(140, Math.min(sr * 0.38, cutoffParam * (0.7 + env * 1.8)));
      const fHarm = Math.min(0.85, 2 * Math.sin((Math.PI * harmCut) * invSr));
      const harmHp = harmSaw - this.harmLp - 0.65 * this.harmBp;
      this.harmBp += fHarm * harmHp;
      this.harmLp += fHarm * this.harmBp;

      const dryL = this.droneLp * 0.72 + this.harmLp * 0.55 + this.harmBp * 0.25;
      const dryR = this.droneLp * 0.72 + this.harmLp * 0.48 - this.harmBp * 0.22;

      // 3. Stereo Space: dual delay~ (7938 / 11907) with 0.35 feedback -> tanh~
      const dL = this.bufL[this.idxL];
      const dR = this.bufR[this.idxR];
      this.bufL[this.idxL] = dryL + dR * 0.35;
      this.bufR[this.idxR] = dryR + dL * 0.35;
      this.idxL = (this.idxL + 1) % this.lenL;
      this.idxR = (this.idxR + 1) % this.lenR;

      const wetL = Math.tanh((dryL + dL * 0.45) * gain * 1.8);
      const wetR = Math.tanh((dryR + dR * 0.45) * gain * 1.8);

      outL[i] = wetL;
      outR[i] = wetR;

      // 4. Modulation bus analysis (mono mix -> 220 Hz SVF split -> onepole followers)
      const mono = 0.5 * (wetL + wetR);
      const splitHp = mono - this.splitLp - qSplit * this.splitBp;
      this.splitBp += fSplit * splitHp;
      this.splitLp += fSplit * this.splitBp;

      this.envAmp += (Math.abs(mono) - this.envAmp) * this.cAmp;
      this.envLow += (Math.abs(this.splitLp) - this.envLow) * this.cLow;
      this.envHigh += (Math.abs(splitHp) - this.envHigh) * this.cHigh;
      this.envPulse = env;

      this.busCounter++;
      if (this.busCounter >= this.busInterval) {
        this.busCounter = 0;
        this.port.postMessage({
          amp: Math.min(1, this.envAmp * 2.4),
          low: Math.min(1, this.envLow * 2.8),
          high: Math.min(1, this.envHigh * 3.2),
          pulse: this.envPulse,
        });
      }
    }

    return true;
  }
}

registerProcessor("rnbo-av-synth", RnboAvSynthProcessor);
