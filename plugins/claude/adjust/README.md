# Adjust by Markifact

Report on Adjust in Claude. Markifact's Adjust MCP pulls installs, cost, revenue, ROAS, retention cohorts, SKAdNetwork and fraud reports for your apps, by network, campaign, ad group, creative, country and platform. It never changes your Adjust setup.

Markifact connects Claude to Google Ads, Meta Ads and 50+ marketing platforms through one hosted MCP server. This plugin focuses on Adjust reporting.

## What you can ask

- "Which networks brought the cheapest installs last month?"
- "What is our day-7 ROAS by campaign?"
- "How many installs were rejected as fraud this week, and from which networks?"

## What you can do

- **Performance:** installs, clicks, impressions, cost, eCPI, revenue and ROAS
- **Cohorts:** cohort revenue, ad revenue and retention
- **SKAdNetwork:** iOS SKAdNetwork results
- **Fraud:** rejected installs and reattributions by reason
- **Breakdowns:** app, network, campaign, ad group, creative, country, platform and date

## What it adds

- The Markifact MCP server, hosted by Markifact.
- A `adjust` skill: which Adjust reporting operations to use and how to review the account.
- A `getting-started` skill: how to find, inspect and run operations, pick connections and accounts, and work with files.

## How it works

The first time Claude uses Markifact, it asks you to sign in to Markifact. Then connect Adjust on the Connections page in the Markifact app.

## Disclosure

This plugin reads your Adjust reports and never changes your Adjust setup. The Markifact server it adds also has tools that change campaigns and settings on the other platforms you connect. Read and write operations are separate, and every write needs your confirmation first.
