# System Architecture (`ARCHITECTURE.md`)

Read this file before changing anything that crosses a service, a data store, or a trust boundary.

## 1. System Overview

Describe the runtime components and how requests or events move between them.

```mermaid
flowchart LR
  Client["Client"] --> Boundary["API / Transport Boundary"]
  Boundary --> Domain["Domain / Service Layer"]
  Domain --> Store["Primary Data Store"]
```

## 2. Trust Boundaries and Authority

- The server is the sole authority for authentication, authorization, quotas, and state transitions.
- Client checks exist only to improve navigation and hide unavailable controls.
- Validate all untrusted input at the entry boundary with allow-list schemas before calling domain logic.

## 3. Authentication, Sessions, and Authorization

- Token or session storage rule (for example, `HttpOnly`, `Secure`, `SameSite` cookies; zero secrets in browser scripts).
- Authorization evaluation order: caller identity -> tenant or owner scope -> role permission -> feature entitlement.

## 4. Data Stores and Cross-Store Invariants

- Primary transactional store and migration path.
- Cache, queue, or search stores and recovery or compensation rules when cross-store writes fail.

## 5. External Contracts and Integrations

- Inbound webhooks or public API endpoints (versioning, rate limits, idempotency).
- Outbound integrations (timeouts, retry policy, SSRF allow-list).

## 6. Configuration and Environment Separation

- `APP_ENV` values: `development`, `staging`, `production`.
- Missing or unknown `APP_ENV` fails closed to production-safe defaults.
- Every variable is documented in `.env.example` and validated at startup.
