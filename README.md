# Agentic Project Template

A ready-to-use starter template for building software with AI coding agents. It works out of the box with **AGY**, **Gemini CLI**, **Claude Code**, **Codex**, and **OpenCode**.

## Requirements

- `git`
- `node` and `npm` (used by skills and CodeGraph)

## Option 1: Start a New Project

1. Click **Use this template** on GitHub, or clone the files without the template `.git` history and start a fresh Git repository:
   ```bash
   git clone --depth 1 https://github.com/emnopal/agentic-template.git my-project
   cd my-project
   rm -rf .git
   git init
   ```
2. Create your local environment file:
   ```bash
   cp .env.example .env
   ```
3. Run the setup script to install all skills, agent plugins, and CodeGraph:
   ```bash
   ./scripts/install-agentic.sh
   ```
   *(Add `--local-only` if you only want to install files inside this project folder without changing global agent settings.)*
4. Open your AI agent (`agy`, `gemini`, `claude`, `codex`, or `opencode`) and tell it what you want to build. The agent will read `AGENTS.md` and `CLAUDE.md` automatically, update your plans and docs, and track every change.

## Option 2: Add to an Existing Project

Open your AI agent inside your existing project and paste this prompt:

```text
Adapt the agentic template from https://github.com/emnopal/agentic-template.git into this repository.

1. Inspect existing files first. Do not read .env and do not delete or overwrite my current docs, rules, or code. Show a short plan if any folder conflicts.
2. Copy the template folders (.claude, .agents, .skills, .rules, .plans, .tracker, .docs), config files (AGENTS.md, CLAUDE.md, opencode.json, .mcp.json, .codexignore), symlinks, and scripts/install-agentic.sh. Merge .gitignore and .env.example safely.
3. Keep all template rules in .rules/01 through 07. Put any project-specific coding rules from my old AGENTS.md or CLAUDE.md into .rules/08-project.md and import it in CLAUDE.md.
4. Run ./scripts/install-agentic.sh, index the codebase with CodeGraph, and fill .docs/ (CONTEXT.md, ARCHITECTURE.md, HOW-TO.md, RELEASE.md, HANDOVER.md, PRD.md) using real facts from this codebase. Put unknown items in .tracker/OPEN_QUESTIONS.md.
5. Run existing tests and linters to verify nothing broke. Do not commit or push yet.
```

## Folder Guide

| Folder or File | What It Does |
| --- | --- |
| `AGENTS.md` | Main instruction file read by `AGY`, `Gemini`, `Codex`, and `OpenCode`. |
| `CLAUDE.md` | Main instruction file read by `Claude Code` (imports `AGENTS.md` and `.rules/`). |
| `.rules/` | Rules that the AI follows on every task (clear writing, CodeGraph, anti-slop, code quality, security, Git, and docs). |
| `.skills/` | Reusable AI skills placed one folder deep so every agent finds them automatically. |
| `.plans/` | Task queue (`TASK_QUEUE.md`), active plans, original baseline plans, and recorded plan changes. |
| `.tracker/` | Automatic log of AI progress, file changes, technical decisions, and open questions. |
| `.docs/` | Project docs: `PRD.md`, `CONTEXT.md`, `ARCHITECTURE.md`, `logic/` (formulas and business rules), `DESIGN.md`, `HOW-TO.md`, `HANDOVER.md`, `CHANGELOG.md`, and `RELEASE.md`. |
| `.claude/` | Claude Code permissions, slash commands (`/resume`, `/security-check`, `/wrap-up`), and task checklists. |
| `.agents/` | Shared settings and links for `AGY`, `Gemini`, `Codex`, and `OpenCode`. |

## Tools Installed by `install-agentic.sh`

1. [anti-slop](https://github.com/miqdadbadjuber/anti-slop): Stops generic AI UI and copy while the agent writes (`during` mode).
2. [rtk](https://github.com/rtk-ai/rtk): Shrinks noisy terminal output to save tokens.
3. [codegraph](https://github.com/colbymchenry/codegraph): Builds a local code graph (`.codegraph/`) so agents find code fast without guessing.
4. [caveman](https://github.com/juliusbrussee/caveman): Compresses context and recovers exact tool output on demand.
5. [claude-plugins-official](https://github.com/anthropics/claude-plugins-official): Official Claude plugins (`security-guidance` and `skill-creator`).
6. [ponytail](https://github.com/dietrichgebert/ponytail): Enforces small, simple code changes without bloat.
7. [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills): Web, UI, and browser engineering skills.
8. [mattpocock/skills](https://github.com/mattpocock/skills): Planning, TDD, code review, domain modeling, and architecture skills.
