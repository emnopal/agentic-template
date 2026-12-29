# Engineering and Testing Rules

## Read Before Changing Rules

1. Read `.docs/CONTEXT.md`, `.docs/ARCHITECTURE.md`, and the matching `.docs/logic/` file before changing any business rule, calculation, or permission check.
2. Search existing modules and tests with CodeGraph to find every caller.
3. Update the existing rule in place. Never add a second parallel version beside the old one.
4. Follow the user's latest instruction when it conflicts with older docs, and update `.docs/` and `.docs/logic/` in the same commit.
5. Document new formulas, calculations, and state machines in `.docs/logic/<area>.md`. Keep short global invariants in `.docs/CONTEXT.md`.

## Smallest Complete Change

- Solve the full task with the least new code.
- Reuse or extend existing modules, helpers, and guards before creating new files.
- Do not add single-implementation abstractions, options for fixed values, or unrequested features.
- Put code in the layer that owns it. Keep entry points, views, and transport handlers thin.
- Record any deliberate temporary limit in code as `shortcut: <limit>, <when to upgrade>`.

## File Size and Migrations

- Keep source files at 400 lines or fewer (1000 lines maximum for verbose compiled backend languages).
- Exclude tests and static catalogues from file-size limits.
- Split a file by responsibility (one concept per file, no extra wrapper) before a change exceeds the limit.
- Do not add lint-ignore comments to bypass file-size limits.
- Never edit a migration that has already shipped. Add a new sequential, idempotent migration instead.

## Testing and Verification

- Ship every new behavior with a test. Ship every bug fix with a regression test that reproduces the bug first.
- Test negative, unauthorized, malformed, and boundary inputs alongside the happy path.
- Keep tests deterministic and isolated, using synthetic data only.
- Stop immediately if a previously passing test fails. Never delete, skip, or weaken tests, linters, or type checks.
