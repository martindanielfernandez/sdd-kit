# Backlog — {{project}}

Source of truth for development tasks. Based on the [PRD](prd.md) and the [RFC](rfc.md).

## Summary

| Block | Tasks | Done | Progress |
| --- | ---: | ---: | ---: |
| **Total** | **0** | **0** | **0%** |

## How it works

- **States:** `Pending`, `In progress`, `Blocked` (reason in Notes), `Later` (out of current scope), `Done`.
- A task is `Done` only when its acceptance criterion is met, in the same change that finishes it.
- Only one task `In progress` at a time.
- **IDs:** `B<block>-<n>` (for example `B1-04`). New tasks go at the end of their block with the next free ID; IDs are never reused.
- Commits and pull requests cite the task ID. The summary is recalculated in the same change that moves a state.
- **Priority:** Must, Should, Could.

Columns: ID · Task · Acceptance criterion · Priority · Depends on · State · Notes.

## 1 · {{first block name}}

| ID | Task | Acceptance criterion | Priority | Depends on | State | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| B1-01 | | | Must | | Pending | |
