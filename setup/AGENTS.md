# AGENTS.md

## Commit workflow

Use the single GitHub Copilot Agent Skill at
[`.github/skills/commit/SKILL.md`](../.github/skills/commit/SKILL.md) for `/commit`.
The same skill is configured for OpenCode through the root `opencode.json` and
`setup/COMMIT_COMMAND.md`.

The workflow starts with a read-only audit. It lists paths and status only; it may parse
`opencode.json` internally but never displays file contents, diffs, remote URLs, or keylogger
log contents. It must present the complete report and ask exactly “Commit these files?” before
any commit. Without an explicit affirmative response, make no changes and do not stage, commit,
or push.

After confirmation, the existing workflow commits only already-staged changes, updates
`CHANGELOG.md` with the progression entry, creates the separate
`docs(changelog): record progression for <hash>` commit, and pushes both commits to `origin`.
Never stage user files, force-push, or expose credentials or secrets. If `CHANGELOG.md` is
already staged, ask the user to unstage it manually.

The existing changelog helper remains at
`.agents/skills/commit-progression-changelog-builder/scripts/update_changelog.py`. Keylogger
log contents must never be opened or analyzed.
