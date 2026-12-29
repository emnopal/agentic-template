# Release and Deployment Guide (`RELEASE.md`)

## 1. Environments

| Environment | `APP_ENV` | Purpose | Safety Rule |
| --- | --- | --- | --- |
| Development | `development` | Local coding and synthetic tests | Safe for local reset |
| Staging | `staging` | Pre-production verification | Require written plan before migrations |
| Production | `production` | Live traffic and real data | Require reviewed PR, approval, and rollback plan |

## 2. Pre-Release Checklist

- [ ] All unit, integration, and regression tests pass.
- [ ] Linter, type check, and dependency audit pass with zero errors.
- [ ] Security Gate in `.rules/05-security.md` passes.
- [ ] UI Delivery Gate in `.rules/03-anti-slop.md` passes (if UI changed).
- [ ] `.env.example`, `.docs/CHANGELOG.md`, and `.docs/HANDOVER.md` are current.
- [ ] Pending migrations are idempotent and tested against staging.

## 3. Deployment Procedure

**Warning**: Confirm backup completion and rollback readiness before deploying to production.

1. Merge the reviewed pull request into `main`.
2. Tag the release commit (`vX.Y.Z`).
3. Build and publish the pinned release artifact.
4. Run forward migrations.
5. Roll out the new version and run the health check below.

## 4. Post-Deploy Health Verification

Document exact health-check endpoints, expected status payloads, and log checks.

## 5. Rollback Procedure

Document exact steps to revert the application artifact and handle schema compatibility if verification fails.
