---
name: sdd-plan
description: Plans one backlog task before any code is written, and waits for the user's approval. Locates the affected code with Graphify, lists small verifiable steps, tests, risks and the model for each step. Use before starting a backlog task, when the user says "plan B1-04", "let's start the next task", or before any change with design decisions or several pieces.
argument-hint: "[task ID]"
---

# Plan a task before coding

**Do not edit files or run commands that change anything until the user approves the plan.**

## 0. Model and mode
- Planning runs on Opus: enter plan mode (with `opusplan`, plan mode uses Opus). If the session is not on Opus or `opusplan`, tell the user and ask them to switch (`/model opusplan`) before planning.
- Opus is the maximum. Never suggest a higher model.

## 1. Read the task
- Find the task in `docs/backlog.md` (or the path the project uses) by ID. No ID given: propose the first `Pending` task with no open dependencies.
- Read its acceptance criterion, dependencies and notes, plus the PRD and RFC sections it touches and the project rules in `CLAUDE.md`.
- If a dependency is not `Done`, or the criterion is ambiguous, say so and ask before planning.

## 2. Locate the code
- Use Graphify first: definitions, callers, impact of the change, tests linked to it. If the graph is older than `HEAD`, read the files changed since then.
- Without Graphify: Explore agent or text search.
- Find what already exists to reuse (helpers, components, patterns) before proposing new code.

## 3. Write the plan
Keep it short and in plain words. Sections:

1. **Goal:** the acceptance criterion, in one or two lines.
2. **Steps:** small and verifiable, in order. Each step lists the files it touches, how it is checked, and **Model:** Sonnet for writing code, Opus only for design with money, security, legal rules or migrations. Planning is always the first step: "Planning · Model: Opus".
3. **Tests:** what proves the criterion is met (unit, integration, end to end), written before or with the code.
4. **Risks:** what could break, data that could be lost or exposed, anything irreversible.
5. **Out of scope:** what this task does not do.
6. **Open decisions:** only real ones, with a recommendation.

## 4. Approval
- Present the plan and wait. Use ExitPlanMode when in plan mode.
- After approval, mark the task `In progress` in the backlog (in the same change as the code), and say which model to use for execution if it differs from the session's.
- Build with `incremental-implementation` and `test-driven-development`. When done, run `/sdd-kit:sdd-review`.

## When to skip
One-off fixes, docs tweaks, merges and questions do not need a plan. Anything in money, security, permissions, migrations or legal rules always does.
