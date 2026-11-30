#!/usr/bin/env bash
# Reports installed tools that overlap with sdd-kit or contradict it, and recommended tools that are missing.
# Read-only: never deletes anything. Mirrors skills/sdd/reference/tools.md; keep both in sync.
set -euo pipefail

skill_dirs=("$HOME/.claude/skills" "$HOME/.agents/skills")
settings="$HOME/.claude/settings.json"

# skill|reason
deletable=(
  "spec-driven-development|replaced by sdd"
  "planning-and-task-breakdown|replaced by sdd-plan; writes tasks/plan.md instead of the backlog"
  "idea-refine|same job as interview-me"
  "code-review-and-quality|same job as ponytail-review (keep only without ponytail)"
  "code-simplification|covered by ponytail and ponytail-review"
  "constraint-driven-development|writes CONSTRAINTS.md; project rules live in CLAUDE.md"
  "git-workflow-and-versioning|recommends trunk-based and no squash; contradicts the branch rule"
)

# plugin|skills|use instead
plugin_overlaps=(
  "caveman|caveman-review, cavecrew-reviewer|ponytail-review"
  "caveman|caveman-explore, cavecrew-investigator|Graphify"
  "caveman|cavecrew-builder, lean-build, surgical-patch, safe-refactor|incremental-implementation + ponytail"
  "caveman|investigate-first|debugging-and-error-recovery"
  "caveman|migration|deprecation-and-migration"
  "caveman|verify-and-stop|sdd-review step 3"
)

recommended=(interview-me incremental-implementation test-driven-development debugging-and-error-recovery
  deprecation-and-migration graphify)

find_skill() {
  local dir
  for dir in "${skill_dirs[@]}"; do
    if [[ -e "$dir/$1" ]]; then echo "$dir/$1"; return 0; fi
  done
  return 1
}

plugin_enabled() {
  [[ -f "$settings" ]] && jq -e --arg p "$1" '.enabledPlugins // {} | to_entries | any(.value == true and (.key | startswith($p + "@")))' "$settings" >/dev/null
}

echo "## Can be deleted (overlap or contradiction)"
found=0
for row in "${deletable[@]}"; do
  IFS='|' read -r name reason <<<"$row"
  if path=$(find_skill "$name"); then
    note=""
    [[ -L "$path" ]] && note=" (link; its source stays in $(readlink "$path"))"
    echo "- $name: $reason. Delete: rm -rf \"$path\"$note"
    found=1
  fi
done
prompt_path=$(find_skill prompt || find_skill promtp || true)
tech_path=$(find_skill prompt-tech || true)
if [[ -n "$prompt_path" && -n "$tech_path" ]]; then
  echo "- prompt and prompt-tech: almost identical; keep one. Delete one of: \"$prompt_path\" \"$tech_path\""
  found=1
fi
[[ $found == 1 ]] || echo "- none"

echo
echo "## Inside plugins (cannot delete one by one): add to \"Do not use\" in CLAUDE.md"
for row in "${plugin_overlaps[@]}"; do
  IFS='|' read -r plugin skills instead <<<"$row"
  if plugin_enabled "$plugin"; then
    echo "- $plugin: $skills. Use instead: $instead"
  fi
done
echo "- built-in: /code-review, /simplify. Use instead: ponytail-review"

echo
echo "## Recommended but not installed (sdd-kit uses the fallback)"
missing=0
plugin_enabled ponytail || { echo "- ponytail plugin: review falls back to code-review-and-quality"; missing=1; }
for name in "${recommended[@]}"; do
  find_skill "$name" >/dev/null || { echo "- $name"; missing=1; }
done
[[ $missing == 1 ]] || echo "- none"
command -v gitleaks >/dev/null || echo "- gitleaks (brew install gitleaks): secrets are not scanned"
command -v gh >/dev/null || echo "- gh (brew install gh): needed for GitHub"
