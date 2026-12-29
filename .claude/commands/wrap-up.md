---
description: Batch updates across .tracker/, .plans/, and .docs/ at task completion.
---

Perform the task wrap-up checklist in `.rules/07-plans-tracker-docs.md`:

1. Gather all completed changes and verification results first, then write updates in one batch.
2. Update `.tracker/PROGRESS.md` and `.tracker/CHANGELOG.md` with files added, changed, or deleted and test evidence.
3. Record new architectural, schema, or dependency choices in `.tracker/DECISIONS.md`.
4. Update `.tracker/OPEN_QUESTIONS.md` if new questions appeared or old ones were answered.
5. Update `.plans/TASK_QUEUE.md` and active plans; log plan deviations in `.plans/changed/<YYYYMMDD-HHMMSS>-<topic>.md`.
6. Update `.docs/HANDOVER.md` and any affected document in `.docs/` (`CONTEXT.md`, `ARCHITECTURE.md`, `PRD.md`, `HOW-TO.md`, `CHANGELOG.md`, `RELEASE.md`).
7. Do not commit or push unless the user asked.

Print a concise summary: updated files, verification result, next task, and open questions.
