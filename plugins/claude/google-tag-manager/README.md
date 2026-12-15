# Google Tag Manager by Markifact

Audit, build and publish Google Tag Manager in Claude. Markifact's Google Tag Manager MCP reviews containers, creates and updates tags, triggers and variables, previews workspaces and publishes versions for web and server containers. Every change waits for your approval.

Markifact connects Claude to Google Ads, Meta Ads and 50+ marketing platforms through one hosted MCP server. This plugin focuses on Google Tag Manager.

## What you can ask

- "Audit the live container for paused, duplicate or untriggered tags"
- "Add a GA4 event tag for form submissions in a new workspace and preview it"
- "Publish the workspace after I review the changes"

## What you can do

- **Changes:** tags, triggers, variables, folders, templates and server-side clients and transformations
- **Releases:** workspaces, preview, versions and publishing
- **Containers:** web and server containers, environments and destinations
- **Audits:** live version, paused and duplicate tags, unused triggers and variables, consent settings

## What it adds

- The Markifact MCP server, hosted by Markifact.
- A `google-tag-manager` skill: how to pick the right account, run reports and audits, and make changes safely.
- A `getting-started` skill: how to find, inspect and run operations, pick connections and accounts, and work with files.

## How it works

The first time Claude uses Markifact, it asks you to sign in to Markifact. Then connect your Tag Manager account on the Connections page in the Markifact app.

## Disclosure

This plugin changes and publishes real Tag Manager containers. Read and write operations are separate, and every write needs your confirmation first.
