# {{project}} — rules for agents and people

Process rules come from the `sdd-kit` plugin. Stack and domain rules go in the "Project rules" section below.

## Models
- Plan with `opusplan` (Opus in plan mode). Write code with Sonnet. **Opus is the maximum**: never a higher model.
- No subagent per task: each one starts without context and rereads files. Only when the user asks.

## Process
- Stages: context → PRD (`docs/prd.md`) → RFC and ADRs (`docs/rfc.md`, `docs/adr/`) → backlog (`docs/backlog.md`) → plan → code → review. Run `/sdd-kit:sdd` to see the current stage.
- **Plan before coding:** for any task with design decisions or several pieces, run `/sdd-kit:sdd-plan` and wait for approval. Skip it for one-off fixes, docs tweaks and questions.
- **Review before merging:** run `/sdd-kit:sdd-review` before opening a pull request. Ask before fixing what it flags, or explain in the PR why not.
- `docs/backlog.md` is the source of truth for tasks. The change that finishes a task cites its ID and updates its state and the summary.
- Before any step that may cost money (cloud, paid APIs, CI minutes), ask first.

## Git and GitHub
- Branches: work on `develop`; `staging` for what is tested before production; `main` only with CI green, merged with squash.
- Conventional Commits citing the task ID, for example `feat(billing): B2-04 monthly charges`.
- Pre-commit hook scans for secrets with `gitleaks` (`git config core.hooksPath .githooks`).
- Never commit secrets, `.env` files or keys.

## Language
- Code in English: identifiers, files, tables, comments, test names, logs, internal errors.
- User-facing text and documentation: {{docs_language}}.

## Replies
- {{closing_rule}}

## Tools: one per job
- Explore code: Graphify first (`graphify-out/` or the Graphify connector); Explore agent only without a graph.
- Vague idea: `interview-me`. Stages, planning, review: `sdd-kit`.
- Build: `incremental-implementation` and `test-driven-development`.
- Debug: `debugging-and-error-recovery`. Migrations: `deprecation-and-migration`.
- Code review: `ponytail-review`. Security: `/security-review`.
- Do not use: {{do_not_use}}.

## Project rules
<!-- Stack, architecture and domain rules for this project. sdd-kit helps write them at the RFC stage. -->
