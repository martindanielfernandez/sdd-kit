#!/usr/bin/env bash
# PreToolUse hook: blocks `gh pr merge` unless sdd-review marked the current HEAD as reviewed.
# shortcut: only checks `gh pr merge` and the local HEAD; a PR from another branch needs that branch checked out.
set -euo pipefail

input=$(cat)
command=$(jq -r '.tool_input.command // ""' <<<"$input")
cwd=$(jq -r '.cwd // "."' <<<"$input")

if ! grep -Eq '(^|[;&|(`[:space:]])gh[[:space:]]+pr[[:space:]]+merge([[:space:]]|$)' <<<"$command"; then
  exit 0
fi

if ! git_dir=$(git -C "$cwd" rev-parse --absolute-git-dir 2>/dev/null); then
  echo "sdd-kit: merge blocked. Not inside a git repo, so the review mark cannot be checked. Run /sdd-kit:sdd-review from the repo." >&2
  exit 2
fi

head=$(git -C "$cwd" rev-parse HEAD)
reviewed=$(cat "$git_dir/sdd-reviewed" 2>/dev/null || true)

if [[ "$reviewed" != "$head" ]]; then
  echo "sdd-kit: merge blocked. HEAD $head has not passed /sdd-kit:sdd-review (last reviewed: ${reviewed:-none}). Run the review first." >&2
  exit 2
fi
