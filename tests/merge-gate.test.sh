#!/usr/bin/env bash
# Tests hooks/merge-gate.sh against a throwaway git repo.
set -euo pipefail
root=$(cd "$(dirname "$0")/.." && pwd)
gate="$root/hooks/merge-gate.sh"
repo=$(mktemp -d)
trap 'rm -rf "$repo"' EXIT
git -C "$repo" init -q && git -C "$repo" -c user.email=t@t -c user.name=t commit -q --allow-empty -m init

run() { jq -n --arg c "$1" --arg d "$2" '{tool_input: {command: $c}, cwd: $d}' | bash "$gate" 2>/dev/null; }
expect() { # name, expected exit code, command, cwd
  local code=0
  run "$3" "$4" || code=$?
  if [[ $code == "$2" ]]; then echo "ok   $1"; else echo "FAIL $1 (got $code, want $2)"; exit 1; fi
}

expect "other command passes" 0 "git status" "$repo"
expect "merge without mark is blocked" 2 "gh pr merge 3 --squash" "$repo"
expect "merge in a chain is blocked" 2 "gh pr checks 3 && gh pr merge 3 --squash" "$repo"
git -C "$repo" rev-parse HEAD > "$repo/.git/sdd-reviewed"
expect "merge with mark on HEAD passes" 0 "gh pr merge 3 --squash" "$repo"
git -C "$repo" -c user.email=t@t -c user.name=t commit -q --allow-empty -m change
expect "new commit invalidates mark" 2 "gh pr merge 3 --squash" "$repo"
expect "outside a repo is blocked" 2 "gh pr merge 3" "/"
expect "similar command passes" 0 "gh pr view 3" "$repo"
