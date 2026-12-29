# Architecture and Engineering Decisions

Append significant architectural, schema, pattern, and dependency decisions here.

## `DEC-001` (Template Baseline): Multi-Agent Single Source of Truth

- **Status**: `accepted`
- **Context**: Multiple AI agents (`AGY`, `Gemini`, `Claude`, `Codex`, `OpenCode`) operate in this repository.
- **Decision**: Keep all rules in `.rules/` and all skills one level deep in `.skills/`. Wire `.claude/`, `.agents/`, and `opencode.json` through imports and relative symlinks instead of copying text.
- **Consequences**: Updating a rule in `.rules/` or adding a skill in `.skills/` updates every agent at once without drift.

## `DEC-002` (Template Baseline): Separate Always-On `.rules/` from On-Demand `.docs/logic/`

- **Status**: `accepted`
- **Context**: Agent rules in `.rules/` load into context on every turn, while domain calculations and formulas grow large and apply only when touching specific modules.
- **Decision**: Keep agent workflow guardrails in `.rules/`, short global domain invariants in `.docs/CONTEXT.md`, and detailed business calculations or regulatory formulas in `.docs/logic/<area>.md`.
- **Consequences**: Prevents per-turn prompt bloat and rule truncation while keeping domain specifications versioned alongside code and tests.
