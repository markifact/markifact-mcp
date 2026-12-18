# Google Data Manager by Markifact

Upload offline conversions and Customer Match lists in Claude. Markifact's Google Data Manager MCP sends offline and enhanced conversions to Google Ads, Floodlight and Google Analytics, adds or removes Customer Match audience members, and checks how each upload was processed. Every upload waits for your approval.

Markifact connects Claude to Google Ads, Meta Ads and 50+ marketing platforms through one hosted MCP server. This plugin focuses on Google Data Manager.

## What you can ask

- "Upload the closed deals in this sheet to Google Ads as offline conversions"
- "Add these customers to our Customer Match list"
- "Did yesterday's conversion upload process without errors?"

## What you can do

- **Offline conversions:** upload one conversion or bulk rows from a sheet to Google Ads, matched by click ID or by email and phone, with value, currency, order ID and consent
- **Advanced events:** Campaign Manager 360 and Display & Video 360 Floodlight, Google Analytics, several destinations at once and cart data
- **Customer Match:** add members to and remove them from Google Ads lists and Display & Video 360 or Ad Manager audiences
- **Upload status:** check how each upload was processed, with error and warning counts

## What it adds

- The Markifact MCP server, hosted by Markifact.
- A `google-data-manager` skill: which Google Data Manager operations to use and how to review the account.
- A `getting-started` skill: how to find, inspect and run operations, pick connections and accounts, and work with files.

## How it works

The first time Claude uses Markifact, it asks you to sign in to Markifact. Then connect Google Data Manager on the Connections page in the Markifact app. Connect Google Ads too, to look up conversion actions and lists.

## Disclosure

This plugin sends conversion and audience data to Google and reads upload status. The Markifact server it adds also has tools that change campaigns and settings on the other platforms you connect. Read and write operations are separate, and every write needs your confirmation first.
