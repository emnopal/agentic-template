# New Endpoint or Interface Checklist

## Preparation
- [ ] Confirm method, path, request schema, response contract, and required role in `.docs/`.
- [ ] Confirm `APP_ENV` is development.
- [ ] Run a live CVE lookup on any new, upgraded, or security-sensitive library before writing code.

## Implementation
- [ ] Keep the transport handler thin; place business logic and data access in the service layer.
- [ ] Validate all inputs at the boundary with an allow-list schema before running business logic.
- [ ] Enforce server-side authentication and object-level authorization (default deny).
- [ ] Return standard status codes and generic client errors without internal stack traces.
- [ ] Apply rate limits, payload bounds, and parameterized queries.

## Verification and Wrap-Up
- [ ] Test happy path, validation errors, unauthenticated access, wrong role, and oversized payloads.
- [ ] Pass the Security Gate in `.rules/05-security.md`.
- [ ] Update API docs, `.docs/CONTEXT.md`, `.tracker/`, and `.plans/`.
