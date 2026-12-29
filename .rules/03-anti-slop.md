# Anti-Slop Rules (`DURING` Mode)

## Mandatory Mode

- Run `antislop` in **`during`** mode on every task.
- Apply anti-slop filters during planning and implementation so slop never enters the repository.
- Announce `antislop active: during (session override).` before the first UI or copy edit in a session.
- Switch to `after` mode only when the user explicitly requests a post-build audit.

## UI and Copy Gates

1. **Direction first**: Read `.docs/DESIGN.md` or user brand guidance before building any interface.
2. **Design Read**: Declare the `ENERGY / RHYTHM / MOTION` dials (`1` to `3`) before writing UI code.
3. **Draft fallback**: If no direction exists and you cannot ask, label the output `draft without direction` (`1/1/1`).
4. **Honest content**: Use real data or explicit markers such as `[REAL DATA]` and `Coming soon`. Never fabricate metrics, quotes, or claims.
5. **Working controls**: Every button, link, form, modal, and theme toggle must work. Remove dead controls.
6. **Complete states**: Build empty, loading, and error states for every data view.
7. **Accessibility**: Meet WCAG AA contrast, full keyboard navigation, visible focus indicators, semantic HTML, and 44px minimum tap targets.
8. **Direct source edits**: Build features in source files. Never patch source or CSS through string-replacement scripts.
9. **Delivery Gate**: Run the build, exercise every interactive control across themes and mobile viewports, and report PASS/FAIL evidence.

## Code Comment Hygiene

- Write comments only for non-obvious reasons, constraints, or hazards.
- Do not write comments that restate code, section banners, changelog notes, or commented-out code.
