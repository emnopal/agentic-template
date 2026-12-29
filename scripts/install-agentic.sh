#!/usr/bin/env bash
# Bootstrap and update the agentic workspace for AGY, Gemini CLI, Claude Code, Codex, and OpenCode.
# Usage: ./scripts/install-agentic.sh [--local-only]

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

LOCAL_ONLY=0
if [[ "${1:-}" == "--local-only" ]]; then
  LOCAL_ONLY=1
fi

SKILLS_DIR="$ROOT_DIR/.skills"
SOURCES_DIR="$SKILLS_DIR/.sources"
mkdir -p "$SOURCES_DIR"

# Ensure multi-agent relative symlinks stay intact.
mkdir -p "$ROOT_DIR/.claude" "$ROOT_DIR/.agents"
ln -sfn ../.skills "$ROOT_DIR/.claude/skills"
ln -sfn ../.rules "$ROOT_DIR/.agents/rules"
ln -sfn ../.skills "$ROOT_DIR/.agents/skills"

# 1. Clone or update all 8 required repositories into .skills/.sources/
REPOS=(
  "miqdadbadjuber/anti-slop"
  "rtk-ai/rtk"
  "colbymchenry/codegraph"
  "juliusbrussee/caveman"
  "anthropics/claude-plugins-official"
  "dietrichgebert/ponytail"
  "vercel-labs/agent-skills"
  "mattpocock/skills"
)

echo "==> Syncing 8 agentic repositories..."
for slug in "${REPOS[@]}"; do
  name="${slug//\//__}"
  target="$SOURCES_DIR/$name"
  url="https://github.com/${slug}.git"
  if [[ -d "$target/.git" ]]; then
    echo "  [update] $slug"
    git -C "$target" pull --ff-only --quiet || echo "  [warn] Could not fast-forward $slug; keeping local copy."
  else
    echo "  [clone]  $slug"
    rm -rf "$target"
    git clone --depth 1 --quiet "$url" "$target"
  fi
done

# 2. Link every discovered SKILL.md folder one level deep into .skills/<skill-name>
#    so AGY, Gemini, Claude, Codex, and OpenCode discover them automatically.
echo "==> Linking skills into .skills/<skill-name>..."
find "$SKILLS_DIR" -maxdepth 1 -type l -exec rm -f {} +

linked_count=0
while IFS= read -r -d '' skill_file; do
  skill_dir="$(dirname "$skill_file")"
  skill_name="$(basename "$skill_dir")"
  # Skip root-level SKILL.md if a repo puts one directly at its checkout root; use repo name instead.
  if [[ "$skill_dir" == "$SOURCES_DIR/"* && "$(dirname "$skill_dir")" == "$SOURCES_DIR" ]]; then
    skill_name="${skill_name#*__}"
  fi
  # Skip template or test fixture SKILL.md files.
  if [[ "$skill_dir" == *"/test"* || "$skill_dir" == *"/tests/"* || "$skill_dir" == *"/fixtures/"* || "$skill_dir" == *"/examples/"* || "$skill_name" == "template"* ]]; then
    continue
  fi
  dest="$SKILLS_DIR/$skill_name"
  if [[ ! -e "$dest" ]]; then
    rel_target="${skill_dir#"$SKILLS_DIR/"}"
    ln -s "$rel_target" "$dest"
    linked_count=$((linked_count + 1))
  fi
done < <(find "$SOURCES_DIR" -maxdepth 5 -name "SKILL.md" -print0 | sort -z)

echo "  Linked $linked_count skills into .skills/."

# 3. Configure anti-slop default mode to DURING (saved global preference if missing).
if [[ "$LOCAL_ONLY" -eq 0 ]]; then
  ANTISLOP_CFG="${XDG_CONFIG_HOME:-$HOME/.config}/antislop/settings.json"
  if [[ ! -f "$ANTISLOP_CFG" ]]; then
    mkdir -p "$(dirname "$ANTISLOP_CFG")"
    printf '{\n  "mode": "during"\n}\n' > "$ANTISLOP_CFG"
    echo "==> Configured global antislop preference: mode=during ($ANTISLOP_CFG)"
  fi
fi

# 4. Install and initialize CodeGraph CLI + MCP + project index (.codegraph/).
echo "==> Setting up CodeGraph..."
if ! command -v codegraph >/dev/null 2>&1; then
  if [[ "$LOCAL_ONLY" -eq 0 ]] && command -v npm >/dev/null 2>&1; then
    echo "  Installing codegraph CLI via npm..."
    npm install -g @colbymchenry/codegraph || true
  fi
fi

if command -v codegraph >/dev/null 2>&1; then
  if [[ "$LOCAL_ONLY" -eq 0 ]]; then
    codegraph install --yes --init || codegraph init || true
  else
    codegraph init || true
  fi
else
  echo "  [warn] codegraph CLI not found in PATH. Install Node/npm and re-run."
fi

# 5. Install and initialize RTK and Caveman CLIs + multi-agent hooks.
echo "==> Setting up RTK and Caveman..."
if ! command -v rtk >/dev/null 2>&1 && [[ "$LOCAL_ONLY" -eq 0 ]]; then
  if command -v brew >/dev/null 2>&1; then
    echo "  Installing rtk via Homebrew..."
    brew install rtk || true
  fi
fi

if command -v rtk >/dev/null 2>&1 && [[ "$LOCAL_ONLY" -eq 0 ]]; then
  rtk init -g --opencode >/dev/null 2>&1 || true
  rtk init -g --agent antigravity >/dev/null 2>&1 || true
  rtk init -g --gemini >/dev/null 2>&1 || true
  echo "  Configured RTK hooks for Claude, OpenCode, AGY, and Gemini."
fi

if ! command -v caveman >/dev/null 2>&1 && [[ "$LOCAL_ONLY" -eq 0 ]]; then
  if command -v npm >/dev/null 2>&1; then
    echo "  Installing @caveman-ai/cli via npm..."
    npm install -g @caveman-ai/cli || true
  fi
fi

if command -v caveman >/dev/null 2>&1 && [[ "$LOCAL_ONLY" -eq 0 ]]; then
  caveman mcp >/dev/null 2>&1 || true
  caveman hooks >/dev/null 2>&1 || true
  echo "  Checked Caveman MCP and lifecycle hooks."
fi

# 6. Register native plugins across AGY, Gemini CLI, Claude Code, Codex, and OpenCode when present.
if [[ "$LOCAL_ONLY" -eq 0 ]]; then
  echo "==> Wiring native agent plugins where CLIs are installed..."

  if command -v agy >/dev/null 2>&1; then
    agy plugin install https://github.com/dietrichgebert/ponytail >/dev/null 2>&1 || true
    agy plugin install https://github.com/miqdadbadjuber/anti-slop >/dev/null 2>&1 || true
    echo "  [agy]      ponytail & anti-slop checked"
  fi

  if command -v gemini >/dev/null 2>&1; then
    gemini extensions install https://github.com/dietrichgebert/ponytail >/dev/null 2>&1 || true
    echo "  [gemini]   ponytail extension checked"
  fi

  if command -v claude >/dev/null 2>&1; then
    claude plugin marketplace add anthropics/claude-plugins-official >/dev/null 2>&1 || true
    claude plugin install security-guidance@claude-plugins-official >/dev/null 2>&1 || true
    claude plugin install skill-creator@claude-plugins-official >/dev/null 2>&1 || true
    claude plugin marketplace add dietrichgebert/ponytail >/dev/null 2>&1 || true
    claude plugin install ponytail@ponytail >/dev/null 2>&1 || true
    claude plugin marketplace add miqdadbadjuber/anti-slop >/dev/null 2>&1 || true
    claude plugin install antislop@anti-slop >/dev/null 2>&1 || true
    echo "  [claude]   claude-plugins-official, ponytail & anti-slop checked"
  fi

  if command -v codex >/dev/null 2>&1; then
    codex plugin marketplace add dietrichgebert/ponytail >/dev/null 2>&1 || true
    codex plugin add ponytail@ponytail >/dev/null 2>&1 || true
    codex plugin marketplace add mattpocock/skills >/dev/null 2>&1 || true
    echo "  [codex]    ponytail & mattpocock/skills marketplaces checked"
  fi

  if command -v opencode >/dev/null 2>&1; then
    opencode plugin add @dietrichgebert/ponytail >/dev/null 2>&1 || true
    echo "  [opencode] @dietrichgebert/ponytail plugin checked"
  fi
fi

echo "==> Agentic workspace setup complete."
