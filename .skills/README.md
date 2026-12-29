# `.skills/` Directory

Central storage for project-scoped agent skills.

## Layout Rule

Every skill must sit **one level deep** at `.skills/<skill-name>/SKILL.md` so `AGY`, `Gemini`, `Claude`, `Codex`, and `OpenCode` discover it automatically.

- Raw git clones created by `scripts/install-agentic.sh` live in `.skills/.sources/` (gitignored).
- Individual skill folders (`<skill-name>/SKILL.md`) are linked directly into `.skills/<skill-name>/`.
- Add custom project skills by creating `.skills/<your-skill>/SKILL.md` with YAML frontmatter (`name` and `description`).
