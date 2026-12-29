# How-To Guide (`HOW-TO.md`)

Step-by-step developer instructions for setting up, running, testing, and debugging this repository.

## 1. Prerequisites

- Git
- Node.js (with `npx` for skill and CodeGraph tooling)
- Project runtime toolchain (`<specify runtime version>`)

## 2. First-Time Setup

1. Copy the example environment file:
   ```bash
   cp .env.example .env
   ```
2. Install agentic skills, plugins, and the CodeGraph index:
   ```bash
   ./scripts/install-agentic.sh
   ```
3. Install project dependencies:
   ```bash
   # <add project dependency install command>
   ```

## 3. Running Locally

Document the exact command to start the local development environment and verify health.

## 4. Running Tests and Quality Gates

Document commands for:
- Full test suite
- Single test file or test case
- Linter and static type check
- Security Gate audit (`/security-check` in Claude Code or checklist in `.rules/05-security.md`)

## 5. Database or Schema Migrations

**Warning**: Never edit a migration that has already shipped.

1. Create a new sequential migration file.
2. Apply and verify the migration locally against synthetic seed data.
3. Commit the migration together with the code and documentation update.

## 6. Troubleshooting

Record common local setup failures, root causes, and verified fixes here.
