---
description: Run the session-start protocol through baseline verification and report state without changing code.
---

Run the session-start protocol below. Do not implement code changes yet.

1. Confirm `CLAUDE.md`, `AGENTS.md`, and all `.rules/*.md` imports appear in `/context`. Read any missing file manually.
2. Check `.codegraph/` at the repository root. Run `codegraph init` if `.codegraph/` is missing and source files exist.
3. Read `.docs/CONTEXT.md`, `.docs/HANDOVER.md`, `.plans/TASK_QUEUE.md`, and `.tracker/OPEN_QUESTIONS.md`.
4. Identify `APP_ENV`. Treat an unknown environment as production.
5. Check `git status`, active branch, and recent commits.
6. Run the project baseline test, lint, and type-check commands from `.docs/CONTEXT.md` if configured.

Report in 15 lines or fewer:
1. Current checkpoint (from `.docs/HANDOVER.md` and `.tracker/PROGRESS.md`).
2. Next unblocked task and its dependencies (from `.plans/TASK_QUEUE.md`).
3. Active environment and git branch status.
4. Baseline verification result.
5. Blockers or open questions.

Stop and wait for user confirmation before editing project files.
