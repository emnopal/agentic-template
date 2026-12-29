# Bug Fix Checklist

## Reproduce
- [ ] Write down reproduction steps plus expected and actual behavior.
- [ ] Reproduce the defect in development before changing production logic.

## Root Cause
- [ ] Locate all callers with CodeGraph (`codegraph callers` / `codegraph impact`).
- [ ] Check related modules for the same defect pattern.
- [ ] Assess security impact (data exposure, auth bypass, injection) and escalate immediately if present.

## Fix and Verify
- [ ] Fix the root cause once in the owning shared module with minimal code.
- [ ] Add a regression test that fails without the fix and passes with it.
- [ ] Run the full test suite, linter, type check, and Security Gate.

## Wrap-Up
- [ ] Update `.tracker/`, `.plans/`, and `.docs/HANDOVER.md`.
