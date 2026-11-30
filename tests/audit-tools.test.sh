#!/usr/bin/env bash
# Tests skills/sdd-setup/scripts/audit-tools.sh with a fake HOME.
set -euo pipefail
root=$(cd "$(dirname "$0")/.." && pwd)
home=$(mktemp -d)
trap 'rm -rf "$home"' EXIT
mkdir -p "$home/.claude/skills/idea-refine" "$home/.claude/skills/prompt" "$home/.claude/skills/prompt-tech" \
  "$home/.agents/skills/git-workflow-and-versioning" "$home/.claude/skills/interview-me"
echo '{"enabledPlugins": {"caveman@caveman": true, "ponytail@ponytail": false}}' > "$home/.claude/settings.json"

out=$(HOME="$home" bash "$root/skills/sdd-setup/scripts/audit-tools.sh")
check() { if grep -q -- "$2" <<<"$out"; then echo "ok   $1"; else echo "FAIL $1"; echo "$out"; exit 1; fi; }
check_not() { if grep -q -- "$2" <<<"$out"; then echo "FAIL $1"; echo "$out"; exit 1; else echo "ok   $1"; fi; }

check "flags idea-refine" "- idea-refine:"
check "flags skill in ~/.agents" "git-workflow-and-versioning"
check "flags prompt duplicate" "prompt and prompt-tech"
check "flags enabled caveman overlaps" "caveman: investigate-first"
check "flags disabled ponytail as missing" "ponytail plugin"
check "lists missing recommended skill" "- graphify"
check_not "does not flag uninstalled skill" "spec-driven-development"
check_not "does not list installed recommended skill" "^- interview-me"
