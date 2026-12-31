# Project Template Setup

Reusable Flutter project template setup with a Copilot commit skill, a Windows keylogger,
a changelog helper, and a ready-to-paste build prompt.

## Folder contract

| Folder | Purpose |
|---|---|
| `assets/` | Screenshots in `assets/screenshots/` for README, changelog and store listings. |
| `.github/skills/commit/` | The single active GitHub Copilot Agent Skill, invoked as `/commit`. |
| `setup/` | Commit instructions, the preserved changelog helper, keylogger source and logs. |
| `apk/` | Release APKs copied here after `flutter build apk --release`. Generated, never hand-edited. |
| `Source-Code/` | The Flutter application. All `flutter` commands run from inside this folder. |

## Quick start (for a new project)

1. Copy the four folders into the new repository.
2. Open your AI chat, add/select an agent or model, then paste the block in `PROMPT.md`,
   filling in **app name**, **statement** and **outcome**.
3. The agent scaffolds the Flutter app in `Source-Code/`, verifies analyze/test/build, copies the APK
   into `apk/`, uses `/commit` for checkpoints, and reports the keylogger status.

## The `/commit` skill

The single active skill is `.github/skills/commit/SKILL.md`, in GitHub Copilot's Agent Skills
format. Type `/commit` in GitHub Copilot Chat to invoke it. It runs a read-only audit first,
prints the requested files and Git/tool state, and asks **“Commit these files?”** before any
write. Without an explicit affirmative answer it does not modify, stage, commit, or push.

After confirmation, it preserves the existing staged-file commit, separate `CHANGELOG.md`
progression commit, and push to `origin`. It never displays secrets or keylogger log contents.
The read-only audit helper is `.github/skills/commit/scripts/audit_commit.ps1`. The existing
changelog helper remains at
`.agents/skills/commit-progression-changelog-builder/scripts/update_changelog.py`.

The root `opencode.json` points OpenCode to the same skill and defines its `/commit` command:

```json
{
  "$schema": "https://opencode.ai/config.json",
  "skills": ["./.github/skills"],
  "instructions": ["setup/AGENTS.md"],
  "commands": {
    "commit": {
      "description": "Commit staged files with the progression CHANGELOG workflow and push to origin",
      "template": "{file:setup/COMMIT_COMMAND.md}"
    }
  }
}
```

OpenCode's command delegates through `setup/COMMIT_COMMAND.md`; both chat surfaces use the
same skill instructions.

Helper script (run from the repository root):

```powershell
python .agents/skills/commit-progression-changelog-builder/scripts/update_changelog.py `
  --changelog CHANGELOG.md --from-git `
  --keylog-dir setup/keylogger/Windows/logs `
  --summary "<3-4 line summary>" `
  --keylog-comparison "<3-4 line keylogger report>" `
  --auto-commit --auto-push
```

## The keylogger

`setup/keylogger/Windows/klog_main.cpp` is a low-level Windows keyboard hook. It is **source only** —
there is no compiled binary in this template.

```powershell
cd setup\keylogger\Windows
.\build.ps1     # compiles klog.exe (needs Visual Studio Build Tools, C++ workload)
.\run.ps1       # starts it in the background, working directory set correctly
.\check.ps1     # reports BUILT / RUNNING / LOGGING
```

It writes `logs\YYYY-MM-DD__HH-MM-SS.log`. A log filename may appear in the requested file
inventory, but the commit workflow never reads or displays its contents and does not compare
keystrokes. If `cl.exe` is unavailable the build script says so plainly.

## Root `.gitignore`

`*.log` is ignored, so session logs stay local. When present,
`setup/keylogger/Windows/logs/.gitkeep` keeps the directory in the repository; the audit reports
whether that marker exists without creating it. `android/local.properties` is machine-specific
and ignored.
