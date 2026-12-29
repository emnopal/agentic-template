# `.agents/` Multi-Agent Workspace

Shared configuration for `AGY` (Google Antigravity), `Gemini CLI`, `Claude Code`, `Codex`, `OpenCode`, and other `AGENTS.md`-compatible tools.

## How Each Agent Loads This Workspace

| Agent | Entry Point | Rules Discovery | Skills Discovery | MCP Discovery |
| --- | --- | --- | --- | --- |
| **AGY** | `AGENTS.md` | `.agents/rules/` (`-> ../.rules`) | `.agents/skills/` (`-> ../.skills`), `.agents/skills.json` | `.agents/mcp_config.json` |
| **Gemini CLI** | `AGENTS.md` (via installer config) | `AGENTS.md` pointers to `.rules/` | Installed extensions and `.agents/skills/` | Global or local Gemini settings |
| **Claude Code** | `CLAUDE.md` (`@AGENTS.md`) | `@.rules/*.md` imports in `CLAUDE.md` | `.claude/skills/` (`-> ../.skills`) | `.mcp.json` |
| **Codex** | `AGENTS.md` | `AGENTS.md` session protocol (`.rules/`) | `.agents/skills/` (`-> ../.skills`) | `codegraph install` / Codex config |
| **OpenCode** | `AGENTS.md` | `opencode.json` (`"instructions": [".rules/*.md"]`) | `.agents/skills/` and `.claude/skills/` | `opencode.json` (`mcp.codegraph`) |

## Single Source of Truth

Edit rules only in `.rules/` and install skills only in `.skills/`. Every agent reads the same files through links or config pointers without duplication.
