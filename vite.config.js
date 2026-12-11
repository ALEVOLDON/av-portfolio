import { defineConfig } from "vite";
import fs from "node:fs";
import path from "node:path";

/**
 * Copies static asset folders (patches/, rnbo/) into dist/ during production builds
 * while keeping the clean root-level directory structure intact.
 */
function copyStaticDirs(dirs) {
  return {
    name: "copy-static-dirs",
    closeBundle() {
      for (const dir of dirs) {
        const src = path.resolve(process.cwd(), dir);
        const dest = path.resolve(process.cwd(), "dist", dir);
        if (fs.existsSync(src)) {
          fs.cpSync(src, dest, { recursive: true });
        }
      }
    },
  };
}

/**
 * Strips the CDN fallback importmap when Vite bundles Three.js locally.
 */
function stripFallbackImportMap() {
  return {
    name: "strip-fallback-importmap",
    transformIndexHtml(html) {
      return html.replace(
        /\s*<!-- Fallback importmap[\s\S]*?<script type="importmap">[\s\S]*?<\/script>/m,
        ""
      );
    },
  };
}

export default defineConfig({
  base: "./",
  server: {
    port: 5173,
    open: false,
  },
  build: {
    target: "es2022",
    outDir: "dist",
    sourcemap: false,
  },
  plugins: [stripFallbackImportMap(), copyStaticDirs(["patches", "rnbo"])],
});
