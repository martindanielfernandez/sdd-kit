---
name: sdd-review
description: Pre-merge gate for any stack. Runs three reviews in order (code analysis, security and secrets, task review against its acceptance criterion and backlog), asks before fixing what they flag, then opens the pull request with gh and merges with squash only when CI is green. Use before opening a pull request or merging, when the user says "review before merge", "ready for PR", or "can we merge".
argument-hint: "[task ID or PR number]"
---

# Review before merging

Run the three reviews on the branch's changes against its base (`develop`, or `main` when promoting). Report every finding before changing code.

## 1. Code analysis
- Run `ponytail-review` on the branch's changes. If it is not installed, use `code-review-and-quality`.
- Check the project rules in `CLAUDE.md` ("Project rules" section) against the diff.

## 2. Vulnerabilities
- Run `/security-review` on the pending changes. If it is not available, use `security-and-hardening`.
- Run `gitleaks git --log-opts="<base>..HEAD" --redact --no-banner`. If gitleaks is missing, say so and continue.
- Look for personal data or tokens in logs, error messages and test fixtures.

## 3. Task review
- The acceptance criterion of each task ID in the branch is met. Show the evidence (test, command output, screenshot).
- The project's checks pass locally: lint, type check, tests, build. Find the commands in `Makefile`, `package.json`, `build.gradle`, `pyproject.toml`, `Cargo.toml` or the CI workflows. Run them; do not assume.
- `docs/backlog.md` is updated in this branch: state `Done`, notes, summary recalculated.
- Nothing was weakened to get green: no skipped tests, new lint suppressions, deleted assertions, or lowered thresholds.

## 4. Findings
- Group findings as **Must fix** (bugs, security, data loss, broken criterion) and **Optional**.
- Ask the user before fixing anything. For each **Must fix** not fixed, the PR body explains why.
- After fixes, rerun the affected review.

## 5. Mark as reviewed
When every **Must fix** is fixed or explained, record the reviewed commit so the merge gate lets it through:

```sh
git rev-parse HEAD > "$(git rev-parse --git-dir)/sdd-reviewed"
```

Any new commit invalidates the mark: review again.

## 6. Pull request and merge
- Push the branch and open the PR with `gh pr create`, using `.github/pull_request_template.md`. Title in Conventional Commits with the task ID; body cites every task ID.
- Changes in money, security, permissions, migrations or legal rules: add a plain-language summary for the product owner.
- Merge only with CI green: `gh pr checks <n>` must show no failed or pending checks other than neutral or skipped. Then `gh pr merge <n> --squash --delete-branch`. Never merge red.
- Do not merge without the user's OK unless the project's `CLAUDE.md` or memory says merges are pre-approved.
- If the project has no CI minutes, run the checks locally (step 3) and follow the project's rule for pushing to `develop`.
