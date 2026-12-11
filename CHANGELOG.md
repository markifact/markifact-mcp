# Changelog

All notable changes to this project will be documented here.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.14] - 2026-12-11

### Changed
- Claude plugin display name is "Google Ads & Meta Ads by Markifact". The plugin id stays `markifact`, so installs are not affected.

## [1.0.13] - 2026-12-11

### Changed
- The `getting-started` skill names the Connections page without its web address and no longer says "link", "credentials" or "$100", in every client.
- Claude plugin: the README no longer names config files or install commands, and the plugin ships the MCP server and the `getting-started` skill only.

## [1.0.12] - 2026-11-20

### Changed
- The agent instructions apply only to requests that use Markifact and no longer describe the host's own tools (shell, file editing), so they never override the IDE assistant.

### Removed
- The always-on Cursor rule and the Cursor script install (`install.sh` and its bundled rule). Install Markifact from Cursor's plugin list or add the server to `mcp.json`.

## [1.0.11] - 2026-11-20

### Changed
- One `getting-started` skill replaces `markifact-overview` and `safe-write-operations` in every client: finding, inspecting and running operations, connections and accounts, files and uploads, confirmation before writes, and feedback.
- Every command carries a `name` in its frontmatter, as the Cursor plugin validator requires.
- Cursor manifest: keywords written the way people search ("google ads" instead of "google-ads"), and no `publisher` field (not part of Cursor's manifest).
- The Cursor rule descriptions match how the rule loads, and the agent instructions name the `requires_approval` flag that `find_operations` returns.

## [1.0.10] - 2026-11-10

### Changed
- Claude plugin skills, commands and agent keep only `name` and `description` frontmatter, the keys the Claude plugin directory accepts from non-Verified organizations.
- Listing keywords cover every supported integration across all manifests, and the Claude plugin README lists them.

## [1.0.9] - 2026-11-10

### Changed
- The Claude plugin now lives in `plugins/claude/markifact/` (the marketplace points there), so the Claude plugin directory reads only Claude's files instead of every client's.
- `.mcp.json` for Claude drops the `auth` field (sign-in uses OAuth discovery without it), and command `argument-hint` values are plain text.
- Line endings pinned to LF in `.gitattributes`.

## [1.0.8] - 2026-10-30

### Added
- Antigravity plugin at `plugins/antigravity/markifact/`: manifest, `mcp_config.json`, a padded logo and the ten portable skills, so Antigravity users get every workflow as a `/` skill. Passes `agy plugin validate --strict`.

## [1.0.7] - 2026-10-04

### Changed
- Claude plugin description now leads with the platforms it runs (Google Ads, Meta Ads, GA4, TikTok Ads, LinkedIn Ads, Shopify).

## [1.0.6] - 2026-09-26

### Changed
- Plugin icon now lives only at `assets/icon.png`, with embedded metadata stripped.
- Added a privacy policy URL to the plugin manifest.

### Removed
- Unused user config options (default account label, preferred currency, default platforms) from all manifests.
- Root `CLAUDE.md`; its content is covered by the `markifact-overview` skill.

## [1.0.5] - 2026-09-20

### Added
- Hermes Agent plugin at `plugins/hermes/markifact` (portable Agent Plugins v1: manifest, `mcp.json`, ten skills generated from `shared/`).

### Changed
- Display name is now "Markifact - Ads & Analytics" on Cursor, Claude, ClawHub and the MCP Registry. Plugin ids are unchanged.
- Platform count updated to 50+ across manifests and docs.
- `bump-version.sh` covers every manifest (ten files) and preserves formatting.

## [1.0.4] - 2026-09-19

### Added
- Cursor plugin manifest (`.cursor-plugin/plugin.json`, `mcp.json`, `assets/icon.png`); Markifact installs as a native Cursor plugin and is listed on cursor.directory.
- `package.json` with package metadata for ClawHub.
- Links to the approved ChatGPT plugin and the Claude connector directory in the install docs; manual setup kept as a fallback.

### Changed
- Cursor rule split in two: the plugin ships a lean always-on rule (agent protocol only, 66 lines) since Cursor loads skills, commands and agents natively; the install script keeps the fully bundled rule.
- Operation count updated to 1000+ across docs and manifests.

## [1.0.0] - 2026-05-03

### Added
- Initial public release.
- Claude Code plugin manifest + marketplace catalog.
- MCP Registry `server.json` (`com.markifact/markifact`).
- Gemini CLI extension with namespaced commands.
- Cursor + Codex install scripts; Windsurf install docs.
- Performance-marketer agent.
- Slash commands: `launch-google-search`, `launch-pmax`, `launch-meta-campaign`, `edit-meta-creative`, `rotate-creative`, `negative-keyword-sweep`, `diagnose-underperformer`.
- Reference skills (preloaded into agent): `markifact-overview`, `safe-write-operations`.
- `sync-skills.sh` source-of-truth to per-client compile pipeline.
- `validate.sh` + `bump-version.sh` release scripts.
- CI workflow that fails when generated files are out of date.
