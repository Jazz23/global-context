#!/usr/bin/env bash
# Emits context.md as SessionStart additionalContext JSON.
# Only bash, sed and awk: works in Git Bash on Windows and on Linux/macOS.
root="${CLAUDE_PLUGIN_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}"
file="$root/context.md"
[ -f "$file" ] || exit 0

tab=$'\t'
escaped=$(sed -e 's/\r$//' -e 's/\\/\\\\/g' -e 's/"/\\"/g' -e "s/${tab}/\\\\t/g" "$file" \
  | awk 'NR > 1 { printf "%s", "\\n" } { printf "%s", $0 }')

printf '{"hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":"%s"}}\n' "$escaped"
