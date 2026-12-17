# GA4 Audit by Markifact

Audit Google Analytics 4 in Claude. Markifact's GA4 Audit runs 58 checks on a GA4 property, from settings, retention, attribution and data streams to traffic quality, events, key events, ecommerce, integrations and personal data in URLs, scores each one Pass, Evaluate or Fail, and fixes what it can after your approval.

Markifact connects Claude to Google Ads, Meta Ads and 50+ marketing platforms through one hosted MCP server. This plugin focuses on auditing Google Analytics 4.

## What you can ask

- "Run a full GA4 audit on our main property"
- "Audit our GA4 property for the last 90 days and give me the results as an Excel file"
- "Which of the failed checks can you fix, and what exactly would you change?"

## What it checks

- **Settings:** time zone, currency, industry, data retention and attribution model and lookback windows
- **Data streams and domains:** inactive or duplicate streams, unexpected domains and staging hostnames
- **Traffic quality:** developer traffic, self-referrals, payment gateway referrals, (not set) sources, UTM case duplicates, engagement rate and traffic spikes
- **Events:** automatic, enhanced measurement, recommended and custom events, the event limit and event naming
- **Key events:** how many, whether they fire, values, purchase, test events and lead counting
- **Ecommerce:** transactions, transaction IDs, duplicates, revenue and item data
- **Integrations and setup:** Google Ads, BigQuery and Firebase links, audiences, custom definitions, site search and channel groups
- **Data quality:** personal data in URLs, (not set) landing pages and annotations

## What it adds

- The Markifact MCP server, hosted by Markifact.
- A `ga4-audit` skill: the 58 checks, how to score them, and the report and fixes to deliver.
- A `getting-started` skill: how to find, inspect and run operations, pick connections and accounts, and work with files.

## How it works

The first time Claude uses Markifact, it asks you to sign in to Markifact. Then connect your Google Analytics account on the Connections page in the Markifact app. Claude scores the 58 checks, delivers an Excel file when it can create files, and lists the fixes it can make.

## Disclosure

The audit itself only reads your GA4 property. Afterwards, Claude can change data retention, property settings, key events and Google Ads links, each only after you approve it. The Markifact server it adds also has tools that change campaigns and settings on the other platforms you connect. Read and write operations are separate, and every write needs your confirmation first.
