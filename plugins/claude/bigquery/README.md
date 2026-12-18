# BigQuery by Markifact

Query and manage BigQuery in Claude. Markifact's BigQuery MCP runs SQL on your datasets, lists projects, datasets and tables, reads table schemas, and creates datasets and tables and inserts rows after your approval. Connect with Google sign-in or a service account.

Markifact connects Claude to Google Ads, Meta Ads and 50+ marketing platforms through one hosted MCP server. This plugin focuses on Google BigQuery.

## What you can ask

- "Which tables are in our marketing dataset, and what columns does the campaigns table have?"
- "From our GA4 export, how many purchases came from each source last week?"
- "Create a table for our weekly ad spend and add these rows"

## What you can do

- **Explore:** projects, datasets, tables and table schemas
- **Query:** run SQL on any table the connection can read, including GA4 exports
- **Write:** create datasets and tables, with the schema detected or set by hand, and insert rows
- **Connect your way:** Google sign-in or a service account limited to the datasets you choose

## What it adds

- The Markifact MCP server, hosted by Markifact.
- A `bigquery` skill: which Google BigQuery operations to use and how to review the account.
- A `getting-started` skill: how to find, inspect and run operations, pick connections and accounts, and work with files.

## How it works

The first time Claude uses Markifact, it asks you to sign in to Markifact. Then connect BigQuery on the Connections page in the Markifact app, with Google sign-in or a service account.

## Disclosure

This plugin reads your BigQuery data and can create datasets and tables and insert rows. The Markifact server it adds also has tools that change campaigns and settings on the other platforms you connect. Read and write operations are separate, and every write needs your confirmation first.
