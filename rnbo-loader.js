/**
 * Cycling '74 RNBO WebAssembly (WASM) drop-in loader tailored for `rnbo_av_synth.rnbopat`.
 *
 * Parameters inside rnbo_av_synth.rnbopat:
 * - base_freq (30..120 Hz, default 55)
 * - cutoff    (80..4000 Hz, default 420)
 * - rate      (0.25..12 Hz, default 2.0)
 * - gain      (0..1, default 0.35)
 *
 * Outports (60 Hz modulation bus):
 * - amp, low, high, pulse
 */

function loadScript(src) {
  return new Promise((resolve, reject) => {
    const existing = document.querySelector(`script[src="${src}"]`);
    if (existing) {
      resolve();
      return;
    }
    const el = document.createElement("script");
    el.src = src;
    el.async = true;
    el.onload = () => resolve();
    el.onerror = () => reject(new Error(`Failed to load RNBO runtime: ${src}`));
    document.head.appendChild(el);
  });
}

/**
 * Checks if `./rnbo/patch.export.json` exists and instantiates an RNBO device.
 * Subscribes to `amp`, `low`, `high`, `pulse` outports via `onOutport(tag, value)`.
 * Returns `{ device, parameters, setParam }` or `null` if no RNBO export is present.
 */
export async function loadRnboDevice(
  audioContext,
  patchUrl = "./rnbo/patch.export.json",
  onOutport = null
) {
  let response;
  try {
    response = await fetch(patchUrl, { cache: "no-store" });
  } catch {
    return null;
  }
  if (!response.ok) return null;

  const patcher = await response.json();
  const rnboVersion = patcher?.desc?.meta?.rnboversion;
  if (!rnboVersion) {
    throw new Error("Invalid RNBO patch.export.json: missing desc.meta.rnboversion");
  }

  if (!window.RNBO) {
    const cdnUrl = `https://c74-public.nyc3.digitaloceanspaces.com/rnbo/${encodeURIComponent(rnboVersion)}/rnbo.min.js`;
    await loadScript(cdnUrl);
  }

  const device = await window.RNBO.createDevice({ context: audioContext, patcher });
  const parameters = new Map();
  device.parameters.forEach((param) => {
    parameters.set(param.id, param);
    if (param.name && !parameters.has(param.name)) {
      parameters.set(param.name, param);
    }
  });

  if (typeof onOutport === "function" && device.messageEvent) {
    device.messageEvent.subscribe((ev) => {
      const val = Array.isArray(ev.payload) ? Number(ev.payload[0]) : Number(ev.payload);
      if (Number.isFinite(val)) {
        onOutport(ev.tag, val);
      }
    });
  }

  function setParam(id, value) {
    const p = parameters.get(id);
    if (!p) return false;
    const min = typeof p.min === "number" ? p.min : -Infinity;
    const max = typeof p.max === "number" ? p.max : Infinity;
    p.value = Math.max(min, Math.min(max, Number(value)));
    return true;
  }

  return { device, parameters, setParam };
}
