# CLAUDE.md

Claude Code auto-loads this file and the imported rules below at every session start.

@AGENTS.md
@.rules/01-language-ste100.md
@.rules/02-codegraph.md
@.rules/03-anti-slop.md
@.rules/04-engineering.md
@.rules/05-security.md
@.rules/06-git-workflow.md
@.rules/07-plans-tracker-docs.md

## Claude Code Workflow

- Run `/context` in a new session to confirm `CLAUDE.md` and all imports above loaded. Read any missing file manually before acting.
- Use `/resume` to run the session-start protocol and baseline verification without modifying code.
- Use `/security-check` to audit uncommitted changes against the Security Gate in `.rules/05-security.md`.
- Use `/wrap-up` to batch updates across `.tracker/`, `.plans/`, and `.docs/` at the end of a task.
- Consult `.claude/templates/` checklists for new features, API endpoints, bug fixes, and tests.
- Batch edits inside `.claude/` because Claude Code treats `.claude/` as a protected path.
