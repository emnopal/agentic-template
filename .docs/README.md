# Project Documentation (`.docs/`)

Living documentation maintained for AI agents. Human-facing documentation stays in `docs/`, `documentation/`, or whichever folder the project owner uses. Humans may also use `.docs/` directly as their main documentation folder if preferred. Update the matching files here in the same commit whenever behavior, commands, schemas, or settings change.

## Document Map

| File | Purpose |
| --- | --- |
| `PRD.md` | Product goals, personas, roles, entitlements, requirements, and acceptance criteria. |
| `CONTEXT.md` | System summary, domain glossary (one word, one meaning), global invariants, data ownership, flows, directory map, and commands. |
| `logic/` | On-demand specifications for business rules, formulas, calculations, state machines, and external standards. |
| `ARCHITECTURE.md` | Component boundaries, trust boundaries, authentication, authorization, data stores, and external contracts. |
| `DESIGN.md` | Brand direction, palette, typography, and `antislop` liveliness dials (`ENERGY / RHYTHM / MOTION`). |
| `HOW-TO.md` | Step-by-step developer tutorial for setup, local runs, testing, migrations, and troubleshooting. |
| `HANDOVER.md` | Current execution checkpoint, completed items, unverified areas, risks, and immediate next step. |
| `CHANGELOG.md` | Versioned release history and notable additions, updates, fixes, and removals. |
| `RELEASE.md` | Environment definitions, pre-release gates, deployment runbook, health checks, and rollback steps. |

For granular per-task logs of every file that AI agents added, updated, or deleted, see `../.tracker/CHANGELOG.md` and `../.tracker/PROGRESS.md`.
