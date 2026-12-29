# Agentic Project Template

General-purpose repository template pre-configured for agentic software engineering across **AGY**, **Gemini CLI**, **Claude Code**, **Codex**, and **OpenCode**.

## Quick Start

1. Create a new repository from this template and enter the directory.
2. Copy the environment template:
   ```bash
   cp .env.example .env
   ```
3. Run the agentic installer to fetch all skills, configure plugins, set `antislop` to `during`, and initialize CodeGraph:
   ```bash
   ./scripts/install-agentic.sh
   ```
   Pass `--local-only` to skip global CLI/plugin registration and install only inside this repository.

## Workspace Layout

| Path | Purpose |
| --- | --- |
| `AGENTS.md` | Shared entry point loaded by `AGY`, `Gemini`, `Codex`, `OpenCode`, and imported by `CLAUDE.md`. |
| `CLAUDE.md` | Claude Code entry point with automatic `@` imports for `AGENTS.md` and `.rules/*.md`. |
| `.rules/` | Modular rules: `ASD-STE100`, CodeGraph auto-init, `antislop` (`DURING`), engineering, security, git, and tracking. |
| `.skills/` | Project skills placed one level deep (`.skills/<skill-name>/SKILL.md`) for automatic multi-agent discovery. |
| `.claude/` | Claude Code permissions (`settings.json`), slash commands (`/resume`, `/security-check`, `/wrap-up`), and checklists. |
| `.agents/` | Multi-agent workspace manifests, MCP config, and links for `AGY`, `Gemini`, `Codex`, and `OpenCode`. |
| `.plans/` | Task queue (`TASK_QUEUE.md`), active plans, immutable `original/` plans, and `changed/` deviation logs. |
| `.tracker/` | AI progress table (`PROGRESS.md`), file change log (`CHANGELOG.md`), decisions (`DECISIONS.md`), and open questions. |
| `.docs/` | Living documentation: `PRD.md`, `CONTEXT.md`, `ARCHITECTURE.md`, `logic/`, `DESIGN.md`, `HOW-TO.md`, `HANDOVER.md`, `CHANGELOG.md`, and `RELEASE.md`. |
| `opencode.json` | OpenCode configuration loading `.rules/*.md` and the CodeGraph MCP server. |
| `.mcp.json` | Project MCP configuration for `codegraph serve --mcp`. |
| `.codexignore` | Ignore rules keeping Codex context clean. |

## Installed Agentic Tooling

`./scripts/install-agentic.sh` installs and wires:

1. [miqdadbadjuber/anti-slop](https://github.com/miqdadbadjuber/anti-slop) (configured to **`during`** mode)
2. [rtk-ai/rtk](https://github.com/rtk-ai/rtk)
3. [colbymchenry/codegraph](https://github.com/colbymchenry/codegraph) (auto-initialized at `.codegraph/`)
4. [juliusbrussee/caveman](https://github.com/juliusbrussee/caveman)
5. [anthropics/claude-plugins-official](https://github.com/anthropics/claude-plugins-official)
6. [dietrichgebert/ponytail](https://github.com/dietrichgebert/ponytail)
7. [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills)
8. [mattpocock/skills](https://github.com/mattpocock/skills)
