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
  plugins: [copyStaticDirs(["patches", "rnbo"])],
});
