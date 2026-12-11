/**
 * Playwright visual & E2E verification for AV // LAB Portfolio.
 * Boots `vite preview` on a local port, tests both Desktop (1280x800) and Mobile (390x844),
 * asserts 0 console/page errors, checks scene switching, Bloom, RU/EN toggle,
 * and saves verification screenshots into `tests/screenshots/`.
 */

import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { spawn, execSync } from "node:child_process";
import { chromium } from "playwright-core";

const ROOT = process.cwd();
const OUT_DIR = path.join(ROOT, "tests", "screenshots");
const PORT = 4179;
const URL = `http://127.0.0.1:${PORT}/`;

fs.mkdirSync(OUT_DIR, { recursive: true });

// Ensure production bundle is fresh
execSync("npm run build", { cwd: ROOT, stdio: "inherit" });

async function waitForServer(url, timeoutMs = 10000) {
  const start = Date.now();
  while (Date.now() - start < timeoutMs) {
    try {
      const res = await fetch(url);
      if (res.ok) return;
    } catch {
      // retry
    }
    await new Promise((r) => setTimeout(r, 200));
  }
  throw new Error(`Preview server did not start within ${timeoutMs}ms`);
}

async function launchBrowser() {
  const launchArgs = ["--use-gl=angle", "--enable-webgl", "--ignore-gpu-blocklist"];
  for (const channel of ["chrome", "msedge", undefined]) {
    try {
      return await chromium.launch({
        headless: true,
        ...(channel ? { channel } : {}),
        args: launchArgs,
      });
    } catch {
      // try next available browser channel
    }
  }
  throw new Error("No Chromium/Chrome/Edge browser found for Playwright visual tests.");
}

const server = spawn(
  process.platform === "win32" ? "npx.cmd" : "npx",
  ["vite", "preview", "--host", "127.0.0.1", "--port", String(PORT), "--strictPort"],
  { cwd: ROOT, stdio: "pipe", shell: process.platform === "win32" }
);

let browser;
try {
  await waitForServer(URL);
  browser = await launchBrowser();

  // --- 1. Desktop (1280x800) ---
  const desktop = await browser.newPage({ viewport: { width: 1280, height: 800 } });
  const errors = [];
  desktop.on("console", (msg) => {
    if (msg.type() === "error") errors.push(`console.error: ${msg.text()}`);
  });
  desktop.on("pageerror", (err) => errors.push(`pageerror: ${err.message}`));

  await desktop.goto(URL, { waitUntil: "networkidle" });
  await desktop.waitForTimeout(800);

  // Inspector should be expanded on desktop
  const desktopCollapsed = await desktop.locator("#dockBody").evaluate((el) => el.classList.contains("collapsed"));
  assert.equal(desktopCollapsed, false, "Inspector should start expanded on desktop");

  // Canvas dimensions should be non-zero
  const box = await desktop.locator("#glCanvas").boundingBox();
  assert.ok(box && box.width >= 1200 && box.height >= 700, "WebGL canvas should fill hero viewport");

  await desktop.screenshot({ path: path.join(OUT_DIR, "desktop-cyber-crystal.png") });

  // Switch through key GPU modes
  for (const preset of ["jitter_pointcloud_02", "jitter_terrain_04", "jitter_swarm_03_ultimate", "jitter_vsynth_03"]) {
    await desktop.selectOption("#sceneSelect", preset);
    await desktop.waitForTimeout(450);
  }
  await desktop.screenshot({ path: path.join(OUT_DIR, "desktop-vsynth.png") });

  // Test EN/RU switcher and Bloom toggle
  await desktop.click('.lang-btn[data-lang="en"]');
  const enTitle = await desktop.locator("h2[data-i18n='projectsTitle']").textContent();
  assert.equal(enTitle?.trim(), "Audio-Visual Projects");

  await desktop.click("#chkBloom");
  await desktop.waitForTimeout(250);
  await desktop.click("#chkBloom");

  // Test RNBO AudioWorklet DSP track + live audio toggle
  await desktop.selectOption("#trackSelect", "rnbo_wasm");
  await desktop.click("#audioToggleBtn");
  await desktop.waitForTimeout(450);
  const rnboPanelHidden = await desktop.locator("#rnboPanel").evaluate((el) => el.classList.contains("hidden"));
  assert.equal(rnboPanelHidden, false, "RNBO DSP panel should be visible when rnbo_wasm track is selected");
  const rnboBadgeText = (await desktop.locator("#rnboModeBadge").textContent())?.trim();
  assert.equal(rnboBadgeText, "WORKLET DSP", `Expected WORKLET DSP badge, got "${rnboBadgeText}"`);
  await desktop.click("#audioToggleBtn");

  // --- 2. Mobile (390x844) ---
  const mobile = await browser.newPage({ viewport: { width: 390, height: 844 } });
  mobile.on("console", (msg) => {
    if (msg.type() === "error") errors.push(`mobile console.error: ${msg.text()}`);
  });
  mobile.on("pageerror", (err) => errors.push(`mobile pageerror: ${err.message}`));

  await mobile.goto(URL, { waitUntil: "networkidle" });
  await mobile.waitForTimeout(700);

  // Inspector should start collapsed on mobile so hero & 3D scene stay unobstructed
  const mobileCollapsed = await mobile.locator("#dockBody").evaluate((el) => el.classList.contains("collapsed"));
  assert.equal(mobileCollapsed, true, "Inspector should start collapsed on mobile");

  // No horizontal overflow on mobile
  const overflow = await mobile.evaluate(() => document.documentElement.scrollWidth > window.innerWidth);
  assert.equal(overflow, false, "Mobile viewport must not have horizontal overflow");

  await mobile.screenshot({ path: path.join(OUT_DIR, "mobile-home.png") });

  assert.deepEqual(errors, [], `Browser errors detected:\n${errors.join("\n")}`);
  console.log("Playwright visual & E2E checks (Desktop 1280x800 + Mobile 390x844): PASS");
  console.log(`Screenshots saved to: ${OUT_DIR}`);
} finally {
  if (browser) await browser.close();
  if (server.pid) {
    if (process.platform === "win32") {
      try {
        execSync(`taskkill /pid ${server.pid} /T /F`, { stdio: "ignore" });
      } catch {
        // already exited
      }
    } else {
      server.kill("SIGTERM");
    }
  }
}
