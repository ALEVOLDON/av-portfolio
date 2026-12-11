/**
 * Antigravity PreToolUse hook for `run_command`: prompts user confirmation
 * before potentially destructive shell operations.
 * Strict camelCase protojson output on stdout.
 */

const DANGEROUS_PATTERNS = [
  /\brm\s+-[a-z]*r[a-z]*f\b/i,
  /\bgit\s+push\b[^\n]*(--force|-f)\b/i,
  /\bgit\s+reset\s+--hard\b/i,
  /\bgit\s+clean\s+-[a-z]*f/i,
  /\bRemove-Item\b[^\n]*-Recurse[^\n]*-Force/i,
];

let raw = "";
process.stdin.setEncoding("utf8");
process.stdin.on("data", (chunk) => {
  raw += chunk;
});
process.stdin.on("end", () => {
  let cmd = "";
  try {
    const payload = JSON.parse(raw || "{}");
    cmd = String(payload?.toolCall?.args?.CommandLine || "");
  } catch {
    process.stdout.write(JSON.stringify({ decision: "allow" }));
    return;
  }

  const matched = DANGEROUS_PATTERNS.find((re) => re.test(cmd));
  if (matched) {
    process.stdout.write(
      JSON.stringify({
        decision: "ask",
        reason: "Potentially destructive command detected by workspace safety-guard hook. Confirm before running.",
      })
    );
    return;
  }

  process.stdout.write(JSON.stringify({ decision: "allow" }));
});
