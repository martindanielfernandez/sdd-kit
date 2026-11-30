# One tool per job

sdd-kit orchestrates tools that already exist. Use one per job; if it is not installed, use the fallback and say so.

| Job | Use | Fallback |
| --- | --- | --- |
| Explore code: where is X, who calls it, what breaks | Graphify (connector or `graphify-out/`) | Explore agent, then text search |
| Vague idea, unclear intent | `interview-me` | Questions from `stages.md` |
| Stages, documents, planning, pre-merge review | `sdd-kit` (`sdd`, `sdd-plan`, `sdd-review`) | — |
| Build a change | `incremental-implementation` + `test-driven-development` | Small steps, test first |
| Keep code minimal | `ponytail` | Project's simplicity rule |
| Debug | `debugging-and-error-recovery` | Reproduce, hypothesis, evidence |
| Schema or API migration | `deprecation-and-migration` | Expand/contract, never destructive in the same release |
| Code review | `ponytail-review` | `code-review-and-quality` |
| Security review | `/security-review` + `gitleaks` | `security-and-hardening` |
| CI setup | `ci-cd-and-automation` | — |
| ADRs and doc drift | `documentation-and-adrs` | `templates/adr.md` |
| UI design | `impeccable` (if the project has it) + `emil-design-eng` | `frontend-ui-engineering` |

## Overlaps to remove

These do the same job as a tool above, or contradict sdd-kit's rules. `/sdd-kit:sdd-setup` reports which ones are installed.

**Safe to delete** (standalone skills in `~/.agents/skills` or `~/.claude/skills`):

| Skill | Why |
| --- | --- |
| `spec-driven-development` | Replaced by `sdd` |
| `planning-and-task-breakdown` | Replaced by `sdd-plan`; writes `tasks/plan.md` instead of the backlog |
| `idea-refine` | Same job as `interview-me` |
| `code-review-and-quality` | Same job as `ponytail-review` (keep only if ponytail is not installed) |
| `code-simplification` | Covered by `ponytail` and `ponytail-review` |
| `constraint-driven-development` | Writes `CONSTRAINTS.md`; project rules live in `CLAUDE.md` |
| `git-workflow-and-versioning` | Recommends trunk-based and no squash; contradicts the branch rule |
| `prompt` or `prompt-tech` | Almost identical; keep one |

**Cannot be deleted one by one** (they ship inside a plugin). List them under "Do not use" in `CLAUDE.md`:

| Plugin | Skills | Use instead |
| --- | --- | --- |
| caveman | `caveman-review`, `cavecrew-reviewer` | `ponytail-review` |
| caveman | `caveman-explore`, `cavecrew-investigator` | Graphify |
| caveman | `cavecrew-builder`, `lean-build`, `surgical-patch`, `safe-refactor` | `incremental-implementation` + `ponytail` |
| caveman | `investigate-first` | `debugging-and-error-recovery` |
| caveman | `migration` | `deprecation-and-migration` |
| caveman | `verify-and-stop` | `sdd-review` step 3 |
| built-in | `/code-review`, `/simplify` | `ponytail-review` |
