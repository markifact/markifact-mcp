---
name: google-ads
description: Work with Google Ads through Markifact. Use for Google Ads reports, account audits, search term and wasted spend reviews, keyword research, and changes to campaigns, ad groups, keywords, budgets, bids and ads.
---

# Google Ads

Use the Markifact tools for every Google Ads task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, field name or metric name.

## Pick the account

1. Run `gads_select_accounts` to list the accounts the connection can reach, and match the user's account name by substring.
2. Pass the chosen account in every later call. Manager (MCC) accounts are resolved for you.
3. Read the account currency from the report or account details and state amounts in it, such as "50 EUR a day".

## Reports

- Use `gads_get_report` for performance data. Check metric and dimension names with `gads_list_report_fields` first.
- Resolve the date range before running, and say which range you used.
- For anything the report does not offer, use `gads_run_gaql_query`. Check current field names with `gads_search_gaql_resources`.
- Performance Max channel spend comes from `gads_get_pmax_channel_split_report`.
- Recent changes made in the account come from `gads_get_account_history`.

## Audits

A useful first audit covers:

- **Wasted spend:** search terms with cost and no conversions, as candidate negatives
- **Budget limits:** campaigns losing impression share to budget
- **Quality:** keywords with low quality score or high cost per conversion
- **Structure:** paused or limited campaigns, ad groups with one ad, missing assets

Present findings as a short table with the numbers, then propose changes. Do not make changes during an audit unless the user asks.

## Changes

- Prefer the dedicated operation for the change, such as `gads_update_campaign_budget`, `gads_update_keyword_bid`, `gads_update_campaign_status` or `gads_add_negative_keywords_to_campaigns`.
- Use `gads_mutate` only when no dedicated operation covers the change.
- Every change runs through `run_write_operation`. Before it, tell the user the account, the entity, the current value and the new value, and wait for their confirmation.
- New campaigns start paused unless the user asks otherwise. Say so when you create one.
- After a change, read the entity back to confirm the new state.

## Keyword research

Use `gads_keyword_planner` for keyword ideas and monthly search volumes. Pass the target locations and language; look up location IDs with `gads_search_geo_targets`.
