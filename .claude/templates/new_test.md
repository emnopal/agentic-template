# New Test Checklist

## Preparation
- [ ] State the exact behavior and failure condition that the test verifies.
- [ ] Never run load or destructive tests against staging or production.

## Implementation
- [ ] Keep the test deterministic, isolated, and independent of external network state.
- [ ] Use synthetic fixtures and placeholders only; never include real credentials or customer data.
- [ ] Clean up temporary files, state, or database rows during teardown.
- [ ] Assert exact outcomes, including rejection and boundary cases.

## Verification
- [ ] Run the test multiple times to confirm zero flakiness.
- [ ] Confirm the standard project test command executes the new test.
