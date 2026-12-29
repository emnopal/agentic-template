# Context and Domain Guide (`CONTEXT.md`)

Read this file before planning any code change.

## 1. What the System Is

Write a concise paragraph describing the system, its deployable units, and its runtime environment.

## 2. Domain Vocabulary (One Word, One Meaning)

Use the exact term in the left column everywhere in code, UI, tests, and docs.

| Canonical Term | Definition | Avoid Synonym |
| --- | --- | --- |
| `<term>` | `<exact meaning in this project>` | `<forbidden synonyms>` |

## 3. Global Domain Invariants and Logic Specs

- List short, project-wide domain invariants here (for example, money precision, UTC storage, or tenant-scoping order).
- Put detailed formulas, calculations, state machines, and regulatory rules in `.docs/logic/<area>.md`.

## 4. Data Ownership

| Entity / Record | Authoritative Store | Notes |
| --- | --- | --- |
| `<entity>` | `<primary store>` | `<invariants or retention>` |

## 5. Main Flows

1. **`<Flow 1 Name>`**: `<entry point>` -> `<validation>` -> `<service>` -> `<store>`.
2. **`<Flow 2 Name>`**: `<trigger>` -> `<worker or handler>` -> `<output>`.

## 6. Directory Map

| Path | Owns | Must Not Contain |
| --- | --- | --- |
| `<entry/handlers>` | Transport parsing, schema validation, status mapping | Business logic or direct queries |
| `<domain/services>` | Business rules, authorization predicates, data access | Transport-specific state |
| `<tests>` | Unit, integration, and regression tests | Real credentials or customer data |

## 7. Commands and Verification

| Purpose | Command | Notes |
| --- | --- | --- |
| Bootstrap agentic tools | `./scripts/install-agentic.sh` | Installs skills, plugins, and CodeGraph index |
| Install dependencies | `<command>` | `<notes>` |
| Start development | `<command>` | `<notes>` |
| Run tests | `<command>` | Must pass before every commit |
| Run linter and type check | `<command>` | Must pass before every commit |
| Build release artifact | `<command>` | `<notes>` |
