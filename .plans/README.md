# `.plans/` Directory

Stores active plans, baseline plans, and recorded plan changes.

## Rules

1. Check `TASK_QUEUE.md` at session start to select the next unblocked task.
2. Copy `TEMPLATE.md` to `<NN>-<topic>.md` before implementing non-trivial work.
3. Archive approved baseline plans in `original/`. Never edit a file inside `original/`.
4. When a user prompt or code discovery alters an active plan, update the active plan and create `changed/<YYYYMMDD-HHMMSS>-<topic>.md` from `changed/TEMPLATE.md`.
