---
name: sdd-setup
description: One-time setup of a project for the sdd-kit process. Creates the private GitHub repo with develop, staging and main branches, installs the PR template and the gitleaks pre-commit hook, writes the process rules into CLAUDE.md, asks how replies should close and which language docs use, and reports installed tools that overlap so the user can delete them. Use when starting a new project, when the user says "set up the repo", "set up sdd-kit", or when a project has no GitHub remote yet.
---

# Set up a project for sdd-kit

Every step that creates something outside the folder (GitHub repo, push) needs the user's OK first. Show what will be done, then do it.

## 1. Look before touching
- `git status`, `git remote -v`, `git branch -a`, existing `CLAUDE.md`, `.github/`, `.githooks/`, `docs/`.
- `gh auth status`. If not logged in, ask the user to run `! gh auth login`.
- Never overwrite an existing file: merge into it, or show the difference and ask.

## 2. Ask the user (one round)
1. Repo name and owner on GitHub (default: folder name, the logged-in account), private or public (default: private).
2. Language for user-facing text and documentation.
3. How replies should close: a short summary of what changed and what was not checked; a question "continue with the next task?"; both; or nothing.

## 3. GitHub
- No git repo: `git init -b main`, first commit.
- No remote: `gh repo create <owner>/<name> --private --source . --push` (or `--public` if chosen).
- Branches: create `develop` and `staging` from `main` and push them. Work happens on `develop`.

## 4. Files from the plugin's `templates/` (`<this skill's directory>/../../templates/`)
- `.github/pull_request_template.md` ← `pull_request_template.md`
- `.githooks/pre-commit` ← `pre-commit` (executable), then `git config core.hooksPath .githooks`. If gitleaks is missing, suggest `brew install gitleaks`; the hook only warns.
- `CLAUDE.md` ← `CLAUDE.md`, replacing `{{project}}`, `{{docs_language}}`, `{{closing_rule}}` with the answers and `{{do_not_use}}` with the "Do not use" list from step 5. If the project already has a `CLAUDE.md`, add the process sections and keep its own rules under "Project rules". Remove rules in it that contradict sdd-kit only after asking.
- `docs/` stays empty; the `sdd` skill creates the PRD, RFC, ADRs and backlog at their stage.

## 5. Overlapping tools
Run the audit script and show its report:

```sh
bash "<this skill's directory>/scripts/audit-tools.sh"
```

It lists which installed skills overlap with sdd-kit or contradict it, which can be deleted (and the command), and which ship inside a plugin and must go in "Do not use". **Do not delete anything**: the user decides.

## 6. Finish
Commit the setup on `develop` (`chore: set up sdd-kit process`), push with the user's OK, and suggest `/sdd-kit:sdd` to start the context stage.
