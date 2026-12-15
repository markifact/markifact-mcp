# Google Analytics by Markifact

Report on and configure Google Analytics in Claude. Markifact's Google Analytics MCP pulls GA4 traffic, conversion, funnel and real-time reports, audits tracking, and manages key events, custom dimensions, audiences and property settings. Every change waits for your approval.

Markifact connects Claude to Google Ads, Meta Ads and 50+ marketing platforms through one hosted MCP server. This plugin focuses on Google Analytics.

## What you can ask

- "Which channels drove the most key events last month, compared with the month before?"
- "Show the checkout funnel drop-off by device for the last 30 days"
- "Mark the generate_lead event as a key event"

## What you can do

- **Reports:** traffic, acquisition, engagement, conversions and revenue, by any GA4 dimension
- **Changes:** key events, custom dimensions and metrics, audiences, data streams and property settings
- **Funnels and real time:** step-by-step funnels with drop-off, and the last 30 minutes of activity
- **Audits:** key events, unassigned traffic, custom definitions, data retention and Google Ads links

## What it adds

- The Markifact MCP server, hosted by Markifact.
- A `google-analytics` skill: how to pick the right account, run reports and audits, and make changes safely.
- A `getting-started` skill: how to find, inspect and run operations, pick connections and accounts, and work with files.

## How it works

The first time Claude uses Markifact, it asks you to sign in to Markifact. Then connect your Google Analytics account on the Connections page in the Markifact app.

## Disclosure

This plugin edits real GA4 property settings. Read and write operations are separate, and every write needs your confirmation first.
