/**
 * Cycling '74 RNBO WebAssembly (WASM) drop-in loader.
 *
 * How to use:
 * 1. In Max 9, export your RNBO patch via: Export Target -> Web Export.
 * 2. Place `patch.export.json` (and optional `dependencies.json`) into `./rnbo/`.
 * 3. When present, `loadRnboDevice()` dynamically loads the matching `@rnbo/js` runtime,
 *    creates the RNBO AudioWorklet device, and connects it into the portfolio's audio buses
 *    so all 3D GPU visuals and SCOPE~ react to your genuine Max DSP.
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
 * Returns `{ device, parameters }` or `null` if no RNBO export is present.
 */
export async function loadRnboDevice(audioContext, patchUrl = "./rnbo/patch.export.json") {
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
  });

  return { device, parameters };
}
