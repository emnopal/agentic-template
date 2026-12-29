# New Feature Checklist

## Preparation
- [ ] Confirm the task and acceptance criteria exist in `.plans/TASK_QUEUE.md` or an active plan.
- [ ] Read `.docs/CONTEXT.md`, `.docs/ARCHITECTURE.md`, and `.docs/PRD.md`.
- [ ] Confirm user approval before adding dependencies or changing schemas.
- [ ] Run a live CVE lookup on any new, upgraded, or security-sensitive library before writing code.

## Implementation
- [ ] Apply `antislop` in **`during`** mode and follow `.rules/01-language-ste100.md`.
- [ ] Reuse existing helpers and keep every source file within the 400-line limit.
- [ ] Build empty, loading, and error states plus keyboard and mobile accessibility for UI views.
- [ ] Handle failure paths cleanly without logging sensitive data.

## Verification and Wrap-Up
- [ ] Add unit, integration, and negative security tests using synthetic data.
- [ ] Pass tests, lint, type checks, UI Delivery Gate (if UI), and Security Gate.
- [ ] Update `.env.example`, `.docs/`, `.plans/`, and `.tracker/`.
