#!/usr/bin/env bash
# PreToolUse hook on the Bash tool: guards `git push`.
# Runs the merchant console's tests and build before letting a push through.
# Blocks (exit 2, message on stderr) if either fails; allows (exit 0) otherwise.
# Any command that isn't a git push is allowed through immediately.

input="$(cat)"

command="$(node -e '
let data = "";
process.stdin.on("data", c => data += c);
process.stdin.on("end", () => {
  try {
    const j = JSON.parse(data);
    process.stdout.write((j.tool_input && j.tool_input.command) || "");
  } catch (e) {}
});
' <<< "$input")"

if ! printf '%s' "$command" | grep -Eq '(^|[;&|]|[[:space:]])git[[:space:]]+push([[:space:]]|$)'; then
  exit 0
fi

project_dir="${CLAUDE_PROJECT_DIR:-$(pwd)}"
app_dir="$project_dir/build-battle/merchant-console"
log_dir="$project_dir/.claude/hooks/logs"
mkdir -p "$log_dir"
test_log="$log_dir/test-output.log"
build_log="$log_dir/build-output.log"

cd "$app_dir" || {
  echo "pre-push-check: could not find merchant-console at $app_dir" >&2
  exit 2
}

if ! npm test > "$test_log" 2>&1; then
  echo "Push blocked: \`npm test\` failed in build-battle/merchant-console." >&2
  echo "See the full output: $test_log" >&2
  tail -n 20 "$test_log" >&2
  exit 2
fi

if ! npm run build > "$build_log" 2>&1; then
  echo "Push blocked: \`npm run build\` failed in build-battle/merchant-console." >&2
  echo "See the full output: $build_log" >&2
  tail -n 20 "$build_log" >&2
  exit 2
fi

exit 0
