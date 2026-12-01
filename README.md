# sdd-kit

A Claude Code plugin that runs a spec-driven development process on any stack. It asks for what each stage needs, pulls context from Google Drive, plans before coding, reviews before merging, and keeps code on GitHub.

It has no stack or domain rules. Those belong to each project's `CLAUDE.md`, and sdd-kit helps write them at the RFC stage. It orchestrates tools you already have (Graphify, `ponytail-review`, `/security-review`, `gitleaks`, `gh`) and falls back when one is missing.

## Install

```
/plugin marketplace add martindanielfernandez/sdd-kit
/plugin install sdd-kit@sdd-kit
```

The repo is private: `gh auth login` must be done on the machine.

## Stages

| Stage | Command | Output |
| --- | --- | --- |
| Set up repo (once) | `/sdd-kit:sdd-setup` | Private GitHub repo, `develop`/`staging`/`main`, PR template, secrets hook, `CLAUDE.md` |
| Context | `/sdd-kit:sdd` | `docs/context.md` with Drive sources |
| PRD | `/sdd-kit:sdd` | `docs/prd.md` |
| RFC and ADRs | `/sdd-kit:sdd` | `docs/rfc.md`, `docs/adr/`, project rules in `CLAUDE.md` |
| Backlog | `/sdd-kit:sdd` | `docs/backlog.md` with IDs and acceptance criteria |
| Plan a task | `/sdd-kit:sdd-plan B1-04` | Approved plan, model per step |
| Review and merge | `/sdd-kit:sdd-review` | Code, security and task reviews; PR; squash merge with CI green |

Each stage asks at most five questions and only what the repo and Drive do not already answer. Nothing moves to the next stage without your approval.

## Process rules

- Models: plan with `opusplan` (Opus in plan mode), code with Sonnet, Opus is the maximum.
- Plan approved before coding; review before merging.
- Branches `develop` → `staging` → `main`; squash into `main` with CI green; Conventional Commits with the task ID.
- `docs/backlog.md` is the source of truth for tasks.
- Code and comments in English; docs language and how replies close are chosen per project.
- One tool per job: see [skills/sdd/reference/tools.md](skills/sdd/reference/tools.md).

## Merge gate

A `PreToolUse` hook blocks `gh pr merge` until `sdd-review` has marked the current `HEAD` as reviewed (`.git/sdd-reviewed`). A new commit needs a new review.

## Overlapping tools

`/sdd-kit:sdd-setup` runs `skills/sdd-setup/scripts/audit-tools.sh`. It reports installed skills that overlap with sdd-kit or contradict it, with the command to delete each one, and plugin skills to list under "Do not use". It never deletes anything.

## Tests

```
bash tests/merge-gate.test.sh
bash tests/audit-tools.test.sh
```

Requires `bash`, `git` and `jq`.
