# CLAUDE.md

@AGENTS.md
@tasks/lessons.md

Everything above is shared with the other agents. Claude Code only:

- `tasks/lessons.md` is imported at the top of this file. Don't load it with a `SessionStart` hook: Claude Code cuts long hook output down to a 2 KB preview.
- A `SessionStart` hook injects the start of `docs/PRD.md`.
- The guards (secrets, deletes, force-push, `main`) are machine-wide, not in this repo.
