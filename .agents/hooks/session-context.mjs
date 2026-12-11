/**
 * Antigravity SessionStart hook: injects concise project memory & verification reminder.
 * Strict camelCase protojson output on stdout.
 */

let raw = "";
process.stdin.setEncoding("utf8");
process.stdin.on("data", (chunk) => {
  raw += chunk;
});
process.stdin.on("end", () => {
  const output = {
    injectSteps: [
      {
        systemMessage: {
          systemMessage:
            "AV // LAB workspace active. Follow AGENTS.md (Hardware Monochrome UI, keep fallback importmap in index.html, GPU GLSL shaders, bilingual RU/EN i18n), read .agents/MEMORY.md for architecture decisions, and run `npm test` after edits.",
        },
      },
    ],
  };
  process.stdout.write(JSON.stringify(output));
});
