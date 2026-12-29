---
description: Audit uncommitted changes against the Security Gate and report findings by severity.
---

1. Run `git status` and inspect `git diff` plus `git diff --staged`.
2. Audit every changed file against `.rules/05-security.md` and the Security Gate checklist.
3. Check for secrets, real customer data, missing boundary validation, unparameterized queries, missing server authorization, SSRF risks, sensitive logs, and unverified dependencies.
4. Run live CVE checks (`osv-scanner`, stack audit tools, `https://api.osv.dev/v1/query`, or web search) on added, upgraded, or security-sensitive libraries. Record `CVE check skipped: no network access` if offline.
5. Group findings by severity (`CRITICAL`, `HIGH`, `MEDIUM`, `LOW`) with file paths, line numbers, and concrete fixes.
6. If zero issues exist, output each Security Gate item with brief verification evidence.
