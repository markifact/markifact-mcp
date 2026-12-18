#!/usr/bin/env bash
# sync-skills.sh — compile shared/ source-of-truth into per-client surfaces.
#
# Inputs:
#   shared/commands/<name>.md          User-invocable workflows (slash commands)
#   shared/skills/<name>/SKILL.md      Model-auto-invocable reference skills
#   shared/agents/<name>.md            Sub-agent personas
#
# Outputs:
#   commands/<name>.md                 (Claude Code  — slash commands)
#   skills/<name>/SKILL.md             (Claude Code  — model-invocable skills)
#   agents/<name>.md                   (Claude Code  — sub-agents)
#   plugins/claude/markifact/skills/  (Claude plugin, copy of skills/ only)
#   plugins/claude/<platform>/skills/getting-started/ (per-platform Claude plugins; each one's own skill is hand-written)
#   gemini/commands/markifact/*.toml   (Gemini CLI   — slash commands as TOML)
#   plugins/codex/markifact/AGENTS.md  (Codex CLI    — single concatenated prompt)
#   plugins/hermes/markifact/skills/   (Hermes Agent — portable Agent Plugins v1 skills)
#   plugins/antigravity/markifact/skills/ (Antigravity — same portable skills)
#
# Run from repo root:  ./scripts/sync-skills.sh
# Check mode (CI):     ./scripts/sync-skills.sh --check

set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

CHECK_MODE=0
if [[ "${1:-}" == "--check" ]]; then
  CHECK_MODE=1
fi

# Per-platform Claude plugins: each carries a copy of getting-started next to its own skill.
PLATFORM_PLUGINS=(ads google-ads meta-ads google-analytics google-search-console google-tag-manager linkedin-ads tiktok-ads microsoft-ads x-ads dv360 snapchat-ads amazon-ads google-business-profile google-merchant-center ad-library openai-ads seo ai-search-visibility pinterest-ads reddit-ads spotify-ads facebook-ads instagram linkedin youtube-analytics tiktok facebook pinterest social-media keyword-research ga4-audit bing-webmaster microsoft-clarity bigquery google-data-manager apple-ads adjust)

OUT_PATHS=(commands skills agents gemini/commands/markifact plugins/codex/markifact/AGENTS.md plugins/hermes/markifact/skills plugins/antigravity/markifact/skills plugins/claude/markifact/skills)
for p in "${PLATFORM_PLUGINS[@]}"; do OUT_PATHS+=("plugins/claude/$p/skills/getting-started"); done

# Capture pre-state for --check
if [[ $CHECK_MODE -eq 1 ]]; then
  PRE_HASH=$(find "${OUT_PATHS[@]}" -type f 2>/dev/null | sort | xargs -I {} sha256sum {} 2>/dev/null | sha256sum)
fi

# --- Clean output dirs (don't touch the input shared/ tree) -----------------
rm -rf commands skills agents gemini/commands/markifact \
       plugins/codex/markifact/AGENTS.md \
       plugins/hermes/markifact/skills \
       plugins/antigravity/markifact/skills \
       plugins/claude/markifact/commands \
       plugins/claude/markifact/skills \
       plugins/claude/markifact/agents
for p in "${PLATFORM_PLUGINS[@]}"; do rm -rf "plugins/claude/$p/skills/getting-started"; done
mkdir -p commands skills agents gemini/commands/markifact \
         plugins/hermes/markifact/skills \
         plugins/antigravity/markifact/skills

# --- 1. Claude Code slash commands (identity copy) -------------------------
for src in shared/commands/*.md; do
  cp "$src" "commands/$(basename "$src")"
done
echo "✓ Claude Code commands → commands/"

# --- 2. Claude Code skills (identity copy) ---------------------------------
for src in shared/skills/*/SKILL.md; do
  name=$(basename "$(dirname "$src")")
  mkdir -p "skills/$name"
  cp "$src" "skills/$name/SKILL.md"
done
echo "✓ Claude Code skills   → skills/"

# --- 3. Claude Code agent (identity copy) ----------------------------------
for src in shared/agents/*.md; do
  cp "$src" "agents/$(basename "$src")"
done
echo "✓ Claude Code agent    → agents/"

# Cursor reads these root copies through .cursor-plugin/plugin.json and documents
# only name and description in skill, agent and command frontmatter, so the root
# copies keep only those two keys (Claude-specific ones such as argument-hint,
# disable-model-invocation, model and the agent's skills list are dropped).
for f in commands/*.md agents/*.md skills/*/SKILL.md; do
  awk 'NR==1 && /^---$/ {fm=1; print; next}
       fm && /^---$/ {fm=0; print; next}
       fm { if ($0 ~ /^[A-Za-z_-]+:/) keep = ($0 ~ /^(name|description):/); if (keep) print; next }
       {print}' "$f" > "$f.tmp" && mv "$f.tmp" "$f"
done

# The Claude plugin itself lives in plugins/claude/markifact (marketplace.json
# source), so the directory scans only Claude's files, not the other tools'.
# The plugin directory refuses frontmatter keys outside its allowed list from
# non-Verified orgs (user-invocable, disable-model-invocation, argument-hint,
# model, and the agent's skills list were refused), so this copy keeps only
# name and description. It ships the skills only, no commands or agent, to keep
# the directory review small.
cp -R skills plugins/claude/markifact/
for f in plugins/claude/markifact/skills/*/SKILL.md; do
  awk 'NR==1 && /^---$/ {fm=1; print; next}
       fm && /^---$/ {fm=0; print; next}
       fm { if ($0 ~ /^[A-Za-z_-]+:/) keep = ($0 ~ /^(name|description):/); if (keep) print; next }
       {print}' "$f" > "$f.tmp" && mv "$f.tmp" "$f"
done
echo "✓ Claude plugin        → plugins/claude/markifact/"

# The per-platform Claude plugins share the getting-started skill; each one's
# own skill (google-ads, meta-ads, ...) lives only in its plugin folder.
for p in "${PLATFORM_PLUGINS[@]}"; do
  cp -R plugins/claude/markifact/skills/getting-started "plugins/claude/$p/skills/"
done
echo "✓ Platform plugins     → plugins/claude/{${PLATFORM_PLUGINS[*]}}/"

# --- 4. Gemini CLI commands (TOML, from shared/commands/) ------------------
for src in shared/commands/*.md; do
  name=$(basename "$src" .md)
  desc=$(awk '/^description:/{sub(/^description:[[:space:]]*/,""); print; exit}' "$src")
  body=$(awk 'BEGIN{f=0} /^---$/{f++; next} f>=2{print}' "$src")
  out="gemini/commands/markifact/${name}.toml"
  {
    printf 'description = %s\n\n' "$(printf '%s' "$desc" | python3 -c 'import json,sys; print(json.dumps(sys.stdin.read().strip()))')"
    printf 'prompt = """\n%s\n"""\n' "$body"
  } > "$out"
done
echo "✓ Gemini commands      → gemini/commands/markifact/"

# --- 5. Shared helper --------------------------------------------------------
# Cursor reads skills/, commands/ and agents/ through .cursor-plugin/plugin.json;
# it ships no rule, so nothing loads into every conversation.
strip_frontmatter() { awk 'BEGIN{f=0} /^---$/{f++; next} f>=2{print}' "$1"; }

# --- 6. Codex AGENTS.md (concatenated prompt) ------------------------------
{
  echo "# Markifact"
  echo
  echo "_Auto-generated. Edit \`shared/\` then run \`./scripts/sync-skills.sh\`._"
  echo
  awk 'BEGIN{f=0} /^---$/{f++; next} f>=2{print}' shared/agents/performance-marketer.md
  echo
  echo "---"
  echo "## Reference skills"
  echo
  for src in shared/skills/*/SKILL.md; do
    name=$(basename "$(dirname "$src")")
    echo "### $name"
    echo
    awk 'BEGIN{f=0} /^---$/{f++; next} f>=2{print}' "$src"
    echo
  done
  echo "---"
  echo "## Workflows"
  echo
  for src in shared/commands/*.md; do
    name=$(basename "$src" .md)
    echo "### $name"
    echo
    awk 'BEGIN{f=0} /^---$/{f++; next} f>=2{print}' "$src"
    echo
  done
} > plugins/codex/markifact/AGENTS.md
echo "✓ Codex AGENTS.md      → plugins/codex/markifact/AGENTS.md"

# --- 7. Hermes Agent and Antigravity skills (portable) ---------------------
# Hermes reads plugins/hermes/markifact/{plugin.json,mcp.json,skills/};
# Antigravity reads plugins/antigravity/markifact/{plugin.json,mcp_config.json,
# skills/}. Neither loads commands, so the agent persona and every workflow
# become skills (Antigravity runs each as /<name>). Frontmatter is name +
# description only; Claude-specific keys (user-invocable,
# disable-model-invocation, argument-hint) are dropped. Antigravity keeps its
# own folder because `agy plugin validate --strict` warns about the repo root's
# Claude, Cursor and Gemini files.
portable_skill() {  # <skills-dir> <dir-name> <source-file>
  local name="$2" src="$3" dir="$1/$2"
  local desc
  desc=$(awk '/^description:/{sub(/^description:[[:space:]]*/,""); print; exit}' "$src")
  mkdir -p "$dir"
  {
    printf -- '---\nname: %s\ndescription: %s\n---\n' "$name" "$desc"
    strip_frontmatter "$src" | sed '1{/^$/d;}'
  } > "$dir/SKILL.md"
}
for out in plugins/hermes/markifact/skills plugins/antigravity/markifact/skills; do
  portable_skill "$out" markifact-agent shared/agents/performance-marketer.md
  for src in shared/skills/*/SKILL.md; do
    portable_skill "$out" "$(basename "$(dirname "$src")")" "$src"
  done
  for src in shared/commands/*.md; do
    portable_skill "$out" "$(basename "$src" .md)" "$src"
  done
done
echo "✓ Hermes skills        → plugins/hermes/markifact/skills/"
echo "✓ Antigravity skills   → plugins/antigravity/markifact/skills/"

# --- Check mode: fail if any output changed --------------------------------
if [[ $CHECK_MODE -eq 1 ]]; then
  POST_HASH=$(find "${OUT_PATHS[@]}" -type f 2>/dev/null | sort | xargs -I {} sha256sum {} 2>/dev/null | sha256sum)
  if [[ "$PRE_HASH" != "$POST_HASH" ]]; then
    echo
    echo "✗ Generated files are out of date. Run ./scripts/sync-skills.sh and commit." >&2
    exit 1
  fi
  echo
  echo "✓ Generated files are up to date."
fi
