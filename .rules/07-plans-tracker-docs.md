# Plans, Tracker, and Documentation Lifecycle

Update `.plans/`, `.tracker/`, and `.docs/` in the same task and commit as the code change.

## `.plans/` (Planning)

1. Read `.plans/TASK_QUEUE.md` before starting work.
2. Create or update an active plan from `.plans/TEMPLATE.md` for every non-trivial task.
3. Keep baseline approved plans unchanged inside `.plans/original/`.
4. When user prompts or code discoveries alter a plan, update the active plan and record the deviation in `.plans/changed/<YYYYMMDD-HHMMSS>-<topic>.md`.

## `.tracker/` (AI Change Tracking)

Record every AI addition, update, and deletion automatically without waiting for a prompt:

- `.tracker/PROGRESS.md`: Update task status, commit hash, and verification result.
- `.tracker/CHANGELOG.md`: Log added, changed, and removed files with a one-line reason.
- `.tracker/DECISIONS.md`: Record architectural, schema, and dependency choices with rationale.
- `.tracker/OPEN_QUESTIONS.md`: Track unresolved questions, who owns the decision, and the current safe fallback.

## `.docs/` (Living Documentation)

Keep all project documents accurate as facts change:

- `.docs/PRD.md`: Product goals, user roles, entitlements, requirements, and acceptance criteria.
- `.docs/ARCHITECTURE.md`: Component boundaries, trust boundaries, auth model, data stores, and contracts.
- `.docs/CONTEXT.md`: System summary, domain glossary, global invariants, data ownership, main flows, directory map, and commands.
- `.docs/logic/`: On-demand specifications for business rules, formulas, calculations, state machines, and external standards.
- `.docs/HOW-TO.md`: Setup, local run, testing, migration, and troubleshooting procedures.
- `.docs/HANDOVER.md`: Latest checkpoint, completed items, unverified areas, risks, and immediate next step.
- `.docs/CHANGELOG.md`: Release history organized by version.
- `.docs/RELEASE.md`: Environments, pre-release checks, deployment steps, health checks, and rollback steps.
