---
name: commit
description: Run the repository's read-only commit audit and, only after explicit confirmation, commit already-staged changes with the progression changelog workflow. Use when asked to audit, prepare, or run /commit.
user-invocable: true
disable-model-invocation: true
---

# Repository Commit Workflow

This is the single `/commit` workflow for GitHub Copilot and OpenCode. Start with the audit on every invocation. The audit must not modify files, the index, or Git history. It may parse `opencode.json` without displaying its contents; do not read diffs or keylogger logs, display file contents or remote URLs, or expose credentials or secrets.

## 1. Run and present the read-only audit

From the repository root, run:

```powershell
& .\.github\skills\commit\scripts\audit_commit.ps1
```

The script prints file paths under `Source-Code/`, `apk/`, `assets/`, and `setup/`, excluding `.dart_tool/`, `build/`, `.idea/`, `*.iml`, and `android/local.properties`. It checks whether required tools are on `PATH`, validates OpenCode project wiring, checks the required workflow files, branch and origin presence, and staged, unstaged, and untracked paths. It prints paths and status only; it never prints file contents or remote URLs.

The expected legacy path `setup/.agents/skills/commit-progression-changelog-builder/SKILL.md` may be reported missing: the existing skill was migrated to `.github/skills/commit/SKILL.md`. The changelog helper remains at `.agents/skills/commit-progression-changelog-builder/scripts/update_changelog.py`.

Present the full audit report, including each `PASS`/`MISSING` result and all listed Git paths. Then ask exactly:

**Commit these files?**

Stop and make no changes unless the user explicitly answers yes to that question. A refusal, ambiguity, or no answer means stop. Do not stage files or amend/rewrite commits.

## 2. Require staged changes and a commit message

Only after explicit confirmation, check `git diff --cached --name-only`. If it is empty, stop and ask the user to stage the intended files themselves. If `CHANGELOG.md` is staged, stop and ask the user to unstage it themselves before retrying; do not alter the index.

Show the already-staged filenames and ask: **What commit message would you like to use for this commit?** Wait for the user's reply. Do not display raw diffs or file contents in the audit report. For the changelog summary, inspect the staged changes only after confirmation and summarize them without reproducing secrets or credentials. Never open or analyze keylogger log contents.

## 3. Preserve the existing two-commit changelog workflow

After the user supplies a commit message:

1. Commit only the files already staged, using the supplied message. Do not stage additional user files.
2. Prepare a 3–4-line plain-English Progression Summary.
3. Use a truthful 3–4-line Keylogger Report that says the keylogger log contents were not accessed and no comparison of recorded keystrokes was performed. Do not infer or fabricate log activity.
4. Run the existing helper to prepend the entry to `CHANGELOG.md`, create its separate changelog commit, and push the resulting commits to `origin`:

   ```powershell
   python .\.agents\skills\commit-progression-changelog-builder\scripts\update_changelog.py `
     --changelog CHANGELOG.md `
     --from-git `
     --keylog-dir setup/keylogger/Windows/logs `
     --summary "<3-4 truthful summary lines>" `
     --keylog-comparison "<3-4 truthful keylogger report lines>" `
     --auto-commit `
     --auto-push
   ```

The helper is the existing changelog generator; do not replace or rewrite it. If a commit, changelog update, or push fails, report the failure explicitly and do not claim success. Report both commit hashes, push status, and the added changelog entry only after verifying them.
