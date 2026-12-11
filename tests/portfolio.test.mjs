import test from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import path from "node:path";
import { execSync } from "node:child_process";

import { TRANSLATIONS } from "../i18n.js";
import { TRACKS } from "../audio-engine.js";
import { PRESETS } from "../visual-engine.js";

const ROOT = process.cwd();
const html = fs.readFileSync(path.join(ROOT, "index.html"), "utf8");

test("all JavaScript modules pass node --check syntax validation", () => {
  const files = [
    "app.js",
    "audio-engine.js",
    "visual-engine.js",
    "i18n.js",
    "rnbo-loader.js",
    "rnbo/rnbo-av-worklet.js",
    "vite.config.js",
  ];
  for (const file of files) {
    execSync(`node --check "${path.join(ROOT, file)}"`, { stdio: "pipe" });
  }
});

test("index.html includes fallback importmap for direct static servers", () => {
  assert.match(html, /<script type="importmap">/);
  assert.match(html, /"three"\s*:/);
  assert.match(html, /"three\/addons\/"\s*:/);
});

test("all data-i18n* keys in index.html exist in both RU and EN dictionaries", () => {
  const keys = new Set();
  for (const m of html.matchAll(/data-i18n(?:|-html|-label|-aria)="([^"]+)"/g)) {
    keys.add(m[1]);
  }
  assert.ok(keys.size >= 60, `Expected >= 60 i18n keys, found ${keys.size}`);

  const missingRu = [...keys].filter((k) => TRANSLATIONS.ru[k] === undefined);
  const missingEn = [...keys].filter((k) => TRANSLATIONS.en[k] === undefined);
  assert.deepEqual(missingRu, [], `Missing RU keys: ${missingRu.join(", ")}`);
  assert.deepEqual(missingEn, [], `Missing EN keys: ${missingEn.join(", ")}`);
});

test("every preset referenced in HTML exists in PRESETS and maps to a valid audio track", () => {
  const refs = new Set();
  for (const m of html.matchAll(/data-load-preset="([^"]+)"/g)) refs.add(m[1]);
  for (const m of html.matchAll(/data-preset="([^"]+)"/g)) refs.add(m[1]);
  for (const m of html.matchAll(/<select id="sceneSelect"[\s\S]*?<\/select>/g)) {
    for (const opt of m[0].matchAll(/<option value="([^"]+)"/g)) refs.add(opt[1]);
  }

  assert.equal(refs.size, 16, `Expected 16 scene presets, found ${refs.size}`);
  for (const key of refs) {
    assert.ok(PRESETS[key], `Missing preset in visual-engine.js: ${key}`);
    assert.ok(TRACKS[PRESETS[key].track], `Invalid track "${PRESETS[key].track}" for preset "${key}"`);
  }
});

test("every .maxpat download link resolves to a valid JSON Max 9 patch", () => {
  const links = [...html.matchAll(/href="(\.\/patches\/[^"]+\.maxpat)"/g)].map((m) => m[1]);
  assert.equal(links.length, 16, `Expected 16 .maxpat links, found ${links.length}`);

  for (const rel of links) {
    const full = path.join(ROOT, rel);
    assert.ok(fs.existsSync(full), `Missing patch file: ${rel}`);
    const parsed = JSON.parse(fs.readFileSync(full, "utf8"));
    assert.ok(parsed.patcher, `Invalid Max patch structure (missing patcher): ${rel}`);
  }
});

test("all bilingual markdown documentation cross-links resolve cleanly", () => {
  const docs = [
    "README.md",
    "README.ru.md",
    "docs/ARCHITECTURE.md",
    "docs/ARCHITECTURE.ru.md",
    "docs/PATCHES.md",
    "docs/PATCHES.ru.md",
    "rnbo/README.md",
  ];
  for (const doc of docs) {
    const full = path.join(ROOT, doc);
    assert.ok(fs.existsSync(full), `Missing doc: ${doc}`);
    const dir = path.dirname(full);
    const content = fs.readFileSync(full, "utf8");
    for (const m of content.matchAll(/\]\((\.\/[^)#]+)\)/g)) {
      const target = path.resolve(dir, m[1]);
      assert.ok(fs.existsSync(target), `Broken link in ${doc}: ${m[1]}`);
    }
  }
});

test("Vite production build succeeds, strips CDN importmap, and copies patches/ and rnbo/", () => {
  execSync("npm run build", { cwd: ROOT, stdio: "pipe" });

  const distHtml = fs.readFileSync(path.join(ROOT, "dist", "index.html"), "utf8");
  assert.doesNotMatch(distHtml, /<script type="importmap">/, "Production dist/index.html should not keep CDN importmap");

  const distPatches = fs.readdirSync(path.join(ROOT, "dist", "patches")).filter((f) => f.endsWith(".maxpat"));
  assert.equal(distPatches.length, 16, `Expected 16 patches in dist/patches, found ${distPatches.length}`);
  assert.ok(fs.existsSync(path.join(ROOT, "dist", "patches", "rnbo_av_synth.rnbopat")));
  assert.ok(fs.existsSync(path.join(ROOT, "dist", "rnbo", "rnbo-av-worklet.js")));
  assert.ok(fs.existsSync(path.join(ROOT, "dist", "rnbo", "README.md")));
});
