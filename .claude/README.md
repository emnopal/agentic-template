# `.claude/` Configuration

Claude Code workspace configuration, slash commands, and task checklists.

## Context Loading

- `../CLAUDE.md` loads automatically at session start and imports `../AGENTS.md` plus every rule in `../.rules/`.
- `skills` links to `../.skills`, so Claude Code discovers every `SKILL.md` folder automatically.
- `settings.json` defines shared `allow`, `ask`, and `deny` guardrails. Keep personal overrides in `settings.local.json` (gitignored).

## Commands and Checklists

- `commands/resume.md`: `/resume` runs the session-start protocol and reports baseline status.
- `commands/security-check.md`: `/security-check` audits uncommitted edits against `.rules/05-security.md`.
- `commands/wrap-up.md`: `/wrap-up` updates `.tracker/`, `.plans/`, and `.docs/` in one batch.
- `templates/`: Checklists for features, endpoints, bug fixes, and tests.
