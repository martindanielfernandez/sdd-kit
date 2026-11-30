---
name: sdd
description: Entry point of the spec-driven development process for any stack. Detects which stage a project is in (context, PRD, RFC and ADRs, backlog, task) and asks only for the information the next stage needs. Use when starting a project or feature, when the user asks "where are we", "what's next", "start SDD", or wants to write a PRD, RFC, ADR or backlog.
---

# SDD: stage detector and guide

Move a project one stage at a time: context → PRD → RFC + ADRs → backlog → task. Never skip a stage without the user's OK, and never move to the next one until the user approves the current document.

## 1. Detect the stage

Check what exists (read-only):

| Check | Stage done when |
| --- | --- |
| `docs/context.md` or source links in `docs/prd.md` | Context gathered |
| `docs/prd.md` | PRD exists and is not `Status: Draft` |
| `docs/rfc.md` and `docs/adr/` | RFC accepted; each significant decision has an ADR |
| `docs/backlog.md` | Has tasks with ID and acceptance criterion |
| `CLAUDE.md` with a "Project rules" section | Project rules written |
| Git remote on GitHub, `.githooks/pre-commit` | Repo set up (`sdd-setup`) |

Projects may use other paths (for example `docs/producto/prd.md`). Search for them before assuming a document is missing, and keep the paths the project already uses.

Tell the user in two or three lines: current stage, what is missing, and the next step.

## 2. Ask for what the next stage needs

Use the question list for that stage in [reference/stages.md](reference/stages.md).

- Before asking, read what already exists: `CLAUDE.md`, `README.md`, docs, and Drive (see step 3). Do not ask what is already answered there.
- Ask at most 5 questions in one round, with concrete options when possible. Use the AskUserQuestion tool when available.
- If an answer is unknown, write it as an open decision in the document instead of guessing.

## 3. Context from Google Drive

At the context stage, and whenever a document mentions material that is not in the repo, follow [reference/drive-context.md](reference/drive-context.md).

## 4. Write the document

Copy the template from the plugin's `templates/` folder (`<this skill's directory>/../../templates/`) (`prd.md`, `rfc.md`, `adr.md`, `backlog.md`) into the project's `docs/`, fill it with the answers and the context, and show the user a short summary. Mark it `Status: Draft` until the user approves it.

- **RFC stage:** also help write the project's own stack and domain rules in the "Project rules" section of `CLAUDE.md` (architecture boundaries, data rules, error format, what never goes in logs). These rules belong to the project, not to sdd-kit.
- **Backlog stage:** split the RFC delivery plan into blocks and tasks. Each task is small (one to three days), has an ID `B<block>-<n>`, an acceptance criterion someone can verify, a priority and its dependencies.

## 5. Hand off

- Repo not on GitHub yet: suggest `/sdd-kit:sdd-setup`.
- Backlog ready: suggest the first `Pending` task with no open dependencies and `/sdd-kit:sdd-plan <ID>`.
- Code ready for a pull request: `/sdd-kit:sdd-review`.

To decide which tool fits a job, see [reference/tools.md](reference/tools.md).
