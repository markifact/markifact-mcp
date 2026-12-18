#!/usr/bin/env bash
# bump-version.sh — bump the version in every manifest in lockstep.
# Usage:  ./scripts/bump-version.sh 0.2.0

set -euo pipefail
NEW="${1:-}"
if [[ -z "$NEW" ]]; then
  echo "Usage: $0 <new-version>  (e.g. 0.2.0)" >&2
  exit 1
fi
if ! [[ "$NEW" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "✗ Version must be semver MAJOR.MINOR.PATCH" >&2
  exit 1
fi

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

python3 - <<PY
import json, pathlib, re
new = "$NEW"
# Every manifest carries the plugin version as "version": "X.Y.Z", either at the
# top level or inside a marketplace "plugins" entry. Replace the text in place so
# the files keep their existing formatting instead of being re-serialised.
pattern = re.compile(r'("version"\s*:\s*")\d+\.\d+\.\d+(")')
for p in [
    "plugins/claude/markifact/.claude-plugin/plugin.json",
    "plugins/claude/ads/.claude-plugin/plugin.json",
    "plugins/claude/google-ads/.claude-plugin/plugin.json",
    "plugins/claude/meta-ads/.claude-plugin/plugin.json",
    "plugins/claude/google-analytics/.claude-plugin/plugin.json",
    "plugins/claude/google-search-console/.claude-plugin/plugin.json",
    "plugins/claude/google-tag-manager/.claude-plugin/plugin.json",
    "plugins/claude/linkedin-ads/.claude-plugin/plugin.json",
    "plugins/claude/tiktok-ads/.claude-plugin/plugin.json",
    "plugins/claude/microsoft-ads/.claude-plugin/plugin.json",
    "plugins/claude/x-ads/.claude-plugin/plugin.json",
    "plugins/claude/dv360/.claude-plugin/plugin.json",
    "plugins/claude/snapchat-ads/.claude-plugin/plugin.json",
    "plugins/claude/amazon-ads/.claude-plugin/plugin.json",
    "plugins/claude/google-business-profile/.claude-plugin/plugin.json",
    "plugins/claude/google-merchant-center/.claude-plugin/plugin.json",
    "plugins/claude/ad-library/.claude-plugin/plugin.json",
    "plugins/claude/openai-ads/.claude-plugin/plugin.json",
    "plugins/claude/seo/.claude-plugin/plugin.json",
    "plugins/claude/ai-search-visibility/.claude-plugin/plugin.json",
    "plugins/claude/pinterest-ads/.claude-plugin/plugin.json",
    "plugins/claude/reddit-ads/.claude-plugin/plugin.json",
    "plugins/claude/spotify-ads/.claude-plugin/plugin.json",
    "plugins/claude/facebook-ads/.claude-plugin/plugin.json",
    "plugins/claude/instagram/.claude-plugin/plugin.json",
    "plugins/claude/linkedin/.claude-plugin/plugin.json",
    "plugins/claude/youtube-analytics/.claude-plugin/plugin.json",
    "plugins/claude/tiktok/.claude-plugin/plugin.json",
    "plugins/claude/facebook/.claude-plugin/plugin.json",
    "plugins/claude/pinterest/.claude-plugin/plugin.json",
    "plugins/claude/social-media/.claude-plugin/plugin.json",
    "plugins/claude/keyword-research/.claude-plugin/plugin.json",
    "plugins/claude/ga4-audit/.claude-plugin/plugin.json",
    "plugins/claude/bing-webmaster/.claude-plugin/plugin.json",
    "plugins/claude/microsoft-clarity/.claude-plugin/plugin.json",
    "plugins/claude/bigquery/.claude-plugin/plugin.json",
    "plugins/claude/google-data-manager/.claude-plugin/plugin.json",
    "plugins/claude/apple-ads/.claude-plugin/plugin.json",
    "plugins/claude/adjust/.claude-plugin/plugin.json",
    ".claude-plugin/marketplace.json",
    ".cursor-plugin/plugin.json",
    ".openclaw-plugin/plugin.json",
    ".openclaw-plugin/marketplace.json",
    "openclaw.plugin.json",
    "plugins/hermes/markifact/plugin.json",
    "plugins/antigravity/markifact/plugin.json",
    "package.json",
    "server.json",
    "gemini-extension.json",
]:
    f = pathlib.Path(p)
    text, count = pattern.subn(rf'\g<1>{new}\g<2>', f.read_text())
    if count == 0:
        raise SystemExit(f"✗ {p}: no version field found")
    json.loads(text)  # refuse to write anything that is no longer valid JSON
    f.write_text(text)
    print(f"✓ {p} → {new}")
PY

echo
echo "Don't forget to:"
echo "  1. Update CHANGELOG.md"
echo "  2. git commit -am 'release: v$NEW'"
echo "  3. git tag v$NEW && git push --tags"
