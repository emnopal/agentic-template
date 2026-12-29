# Domain Logic and Calculations (`.docs/logic/`)

On-demand specifications for business rules, calculations, formulas, state transitions, and external standards.

## Why Domain Logic Lives Here Instead of `.rules/`

- `.rules/` loads into the agent context on every turn and governs *how* the agent works.
- `.docs/CONTEXT.md` holds short, cross-cutting domain invariants that apply across the whole codebase.
- `.docs/logic/<area>.md` holds detailed formulas, calculation steps, edge cases, and regulatory or business sources loaded only when a task touches `<area>`.

## Rules

1. Read the matching `<area>.md` file before adding or changing any calculation, state machine, or business rule.
2. Copy `TEMPLATE.md` to `<area>.md` (or `<domain>/<topic>.md`) when introducing a new business-rule area.
3. Update the existing rule in place instead of creating a parallel version, and commit the `<area>.md` update with the code change.
