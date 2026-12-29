#!/usr/bin/env bash
# Bootstrap and update the agentic workspace for AGY, Gemini CLI, Claude Code, Codex, and OpenCode.
# Usage: ./scripts/install-agentic.sh [--local-only]
#
# Repositories and npm packages are pinned. To update one, review the upstream diff,
# check it for advisories (https://osv.dev), then change its pin below.
# Not pinned: rtk (Homebrew core has no version pin) and claude-plugins-official
# (Claude Code accepts that marketplace only from Anthropic's GitHub repository).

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

CODEGRAPH_VERSION="1.6.7"
CAVEMAN_VERSION="5.1.0"
PONYTAIL_NPM_VERSION="5.4.0"

# Run an optional step. Show its output, and warn instead of stopping when it fails.
try() {
  "$@" || echo "  [warn] Failed: $*"
}

# Ensure multi-agent relative symlinks stay intact.
mkdir -p "$ROOT_DIR/.claude" "$ROOT_DIR/.agents"
ln -sfn ../.skills "$ROOT_DIR/.claude/skills"
ln -sfn ../.rules "$ROOT_DIR/.agents/rules"
ln -sfn ../.skills "$ROOT_DIR/.agents/skills"

# 1. Check out all 8 required repositories at their pinned commits in .skills/.sources/
REPOS=(
  "miqdadbadjuber/anti-slop 52d3fb00f8a7b66d34e0fdafd381920914e59c41"
  "rtk-ai/rtk 71ee8894753c3069f1d7170af8018e20cae2e998"
  "colbymchenry/codegraph c0cf8180a8b519dff4b5ffdc075dd1e5fff50f9b"
  "juliusbrussee/caveman 95227c7c981aa64e97c2398cb3d704e2612fe4b7"
  "anthropics/claude-plugins-official c9308d8f85c0dd11919e9c9620743e5246980241"
  "dietrichgebert/ponytail c01848810e995f356b91dfcf5d1d24fa8c5dda67"
  "vercel-labs/agent-skills 18e8440f8e9eebe072fe1617bf19af957e942a97"
  "mattpocock/skills 558baad362af1352fb24c7998d758ba15ed8d581"
)

echo "==> Syncing 8 agentic repositories..."
for entry in "${REPOS[@]}"; do
  read -r slug commit <<< "$entry"
  target="$SOURCES_DIR/${slug//\//__}"
  if [[ ! -d "$target/.git" ]]; then
    git init --quiet "$target"
  fi
  if ! git -C "$target" cat-file -e "$commit^{commit}" 2>/dev/null; then
    git -C "$target" fetch --depth 1 --quiet "https://github.com/${slug}.git" "$commit"
  fi
  git -C "$target" checkout --detach --quiet "$commit"
  if [[ "$(git -C "$target" rev-parse HEAD)" != "$commit" || -n "$(git -C "$target" status --porcelain)" ]]; then
    echo "  [error] $slug does not match its pinned commit $commit. Check $target." >&2
    exit 1
  fi
  echo "  [pinned] $slug ${commit:0:12}"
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
    try npm install -g --ignore-scripts "@colbymchenry/codegraph@$CODEGRAPH_VERSION"
  fi
fi

if command -v codegraph >/dev/null 2>&1; then
  if [[ "$LOCAL_ONLY" -eq 0 ]]; then
    codegraph install --yes --init || try codegraph init
  else
    try codegraph init
  fi
else
  echo "  [warn] codegraph CLI not found in PATH. Install Node/npm and re-run."
fi

# 5. Install and initialize RTK and Caveman CLIs + multi-agent hooks.
echo "==> Setting up RTK and Caveman..."
if ! command -v rtk >/dev/null 2>&1 && [[ "$LOCAL_ONLY" -eq 0 ]]; then
  if command -v brew >/dev/null 2>&1; then
    echo "  Installing rtk via Homebrew..."
    try brew install rtk
  fi
fi

if command -v rtk >/dev/null 2>&1 && [[ "$LOCAL_ONLY" -eq 0 ]]; then
  try rtk init -g --opencode
  try rtk init -g --agent antigravity
  try rtk init -g --gemini
  echo "  Configured RTK hooks for Claude, OpenCode, AGY, and Gemini."
fi

if ! command -v caveman >/dev/null 2>&1 && [[ "$LOCAL_ONLY" -eq 0 ]]; then
  if command -v npm >/dev/null 2>&1; then
    echo "  Installing @caveman-ai/cli via npm..."
    try npm install -g --ignore-scripts "@caveman-ai/cli@$CAVEMAN_VERSION"
  fi
fi

if command -v caveman >/dev/null 2>&1 && [[ "$LOCAL_ONLY" -eq 0 ]]; then
  try caveman mcp
  try caveman hooks
  echo "  Checked Caveman MCP and lifecycle hooks."
fi

# 6. Register native plugins across AGY, Gemini CLI, Claude Code, Codex, and OpenCode when present.
if [[ "$LOCAL_ONLY" -eq 0 ]]; then
  echo "==> Wiring native agent plugins where CLIs are installed..."

  # Install from the pinned checkouts, so a plugin cannot change without a pin change.
  PONYTAIL_DIR="$SOURCES_DIR/dietrichgebert__ponytail"
  ANTISLOP_DIR="$SOURCES_DIR/miqdadbadjuber__anti-slop"

  if command -v agy >/dev/null 2>&1; then
    echo "  [agy]"
    try agy plugin install "$PONYTAIL_DIR"
    try agy plugin install "$ANTISLOP_DIR"
  fi

  if command -v gemini >/dev/null 2>&1; then
    echo "  [gemini]"
    try gemini extensions install "$PONYTAIL_DIR"
  fi

  # Local scope: the marketplace paths point into this repository.
  if command -v claude >/dev/null 2>&1; then
    echo "  [claude]"
    try claude plugin marketplace add --scope local "$PONYTAIL_DIR"
    try claude plugin install --scope local ponytail@ponytail
    try claude plugin marketplace add --scope local "$ANTISLOP_DIR"
    try claude plugin install --scope local antislop@anti-slop
    try claude plugin marketplace add --scope local anthropics/claude-plugins-official
    try claude plugin install --scope local security-guidance@claude-plugins-official
    try claude plugin install --scope local skill-creator@claude-plugins-official
  fi

  # Codex needs no plugin step: it reads the pinned skills through .agents/skills.
  # The ponytail marketplace for Codex always installs the main branch.

  if command -v opencode >/dev/null 2>&1; then
    echo "  [opencode]"
    try opencode plugin add "@dietrichgebert/ponytail@$PONYTAIL_NPM_VERSION"
  fi
fi

echo "==> Agentic workspace setup complete."
