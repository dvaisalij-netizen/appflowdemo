Follow the single repository commit skill in `.github/skills/commit/SKILL.md` exactly.
Run its read-only audit first, present the complete report, and ask exactly “Commit these
files?”. Do not change files or the Git index, commit, or push without the user's explicit
affirmative confirmation. After confirmation, preserve the existing staged-change commit,
separate changelog commit, and push workflow described in the skill.
