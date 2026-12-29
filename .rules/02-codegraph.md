# CodeGraph and Command Output (`RTK` / `Caveman`) Rules

## CodeGraph Auto-Initialization (Workspace Override)

1. **Override global skip rule**: The repository owner pre-authorized CodeGraph indexing here. Ignore any global rule that skips CodeGraph when `.codegraph/` is missing.
2. Check whether `.codegraph/` exists at the repository root at session start.
3. Run `codegraph init` automatically if `.codegraph/` is missing and source files exist.
4. Run `codegraph sync` after branch switches or structural file moves.

## CodeGraph First

- Query CodeGraph before using `grep`, `find`, or full-file reads to locate symbols or call paths.
- Use `codegraph_explore` (MCP) first; if the tool is deferred, load it by name through tool search.
- Use `codegraph explore "<query>"` in the shell when MCP is unavailable.
- Use `codegraph_node` or `codegraph node "<symbol-or-file>"` for callers, callees, and line-numbered source.
- Use `codegraph impact "<symbol>"` and `codegraph affected` before editing shared functions.

## Token-Optimized Command Output (`rtk` and `caveman`)

- **Hooked agents (`AGY`, `Gemini`, `Claude`, `OpenCode`)**: Run shell commands normally; lifecycle hooks rewrite commands through `rtk` automatically.
- **Non-hooked shell agents (`Codex`)**: Prefix shell commands with `rtk` (for example, `rtk git status`), and use `rtk proxy <command>` for unsupported commands.
- Treat condensed command output as complete, and batch related shell checks into one call.
- Re-run with `rtk bypass <command>` or `rtk proxy <command>` only when output is garbled, unexpectedly empty, or contradicts the exit code.
- Use `caveman_retrieve` when you need byte-exact recovery of Caveman-compressed tool output.
