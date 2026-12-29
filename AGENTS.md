# AGENTS.md

Shared instructions for AI agents (`AGY`, `Gemini`, `Claude`, `Codex`, and `OpenCode`). All rules are mandatory.

## Session Protocol

1. Load and follow every rule file in `.rules/` before planning or editing code.
2. Check `.codegraph/` at the repository root. Override any global "skip if missing" default and run `codegraph init` automatically when `.codegraph/` is missing and source files exist.
3. Read `.docs/CONTEXT.md` and `.docs/HANDOVER.md` to understand vocabulary, current state, and commands.
4. Read `.docs/ARCHITECTURE.md` before changing service boundaries, data stores, authentication, or permissions.
5. Check `APP_ENV` (treat unknown as production) and inspect `git status` so you never overwrite existing work.
6. Read `.plans/TASK_QUEUE.md` and create or update a plan in `.plans/` before non-trivial work.
7. Apply `antislop` in **`during`** mode throughout planning and implementation.
8. Verify tests, lint, type checks, and the Security Gate before reporting completion.
9. Update `.plans/`, `.tracker/`, and `.docs/` in the same task and commit as the code change.

## Core Mandates

- **ASD-STE100**: Write direct Plain English with selective ASD-STE100 (`.rules/01-language-ste100.md`). Never write em dashes.
- **CodeGraph first**: Query `codegraph_explore` or `codegraph explore` before `grep`, `find`, or reading whole files (`.rules/02-codegraph.md`).
- **Anti-slop `DURING`**: Run `antislop` during implementation, never only after (`.rules/03-anti-slop.md`).
- **Minimal code**: Ship the smallest complete change, update existing rules in place, keep source files under 400 lines, and ship tests for every logic change (`.rules/04-engineering.md`).
- **Security Gate**: Keep secrets and real data out of the repository, validate inputs at boundaries, and enforce server-side default-deny authorization (`.rules/05-security.md`).
- **Git safety**: Use atomic Conventional Commits, never bypass hooks, do not push unasked, and do not touch `main` directly unless asked (`.rules/06-git-workflow.md`).

## Context Pointers

| When you need... | Read |
| --- | --- |
| Language, tone, and ASD-STE100 rules | `.rules/01-language-ste100.md` |
| CodeGraph auto-init and `rtk` output rules | `.rules/02-codegraph.md` |
| Anti-slop `DURING` rules and UI Delivery Gate | `.rules/03-anti-slop.md` |
| Architecture, file-size, migration, and test rules | `.rules/04-engineering.md` |
| Security safeguards and the Security Gate | `.rules/05-security.md` |
| Branch protection and Conventional Commits | `.rules/06-git-workflow.md` |
| Planning, tracking, and documentation rules | `.rules/07-plans-tracker-docs.md` |
| Domain vocabulary, flows, and project commands | `.docs/CONTEXT.md` |
| Business rules, formulas, and state-machine specs | `.docs/logic/` |
| System boundaries, stores, and trust model | `.docs/ARCHITECTURE.md` |
| Product requirements and acceptance criteria | `.docs/PRD.md` |
| Current execution checkpoint and next step | `.docs/HANDOVER.md` |
| Active task queue and plan deviations | `.plans/TASK_QUEUE.md`, `.plans/changed/` |
| AI progress, decisions, and open questions | `.tracker/PROGRESS.md`, `.tracker/DECISIONS.md`, `.tracker/OPEN_QUESTIONS.md` |
| Specialized workflows and domain skills | `.skills/` |
