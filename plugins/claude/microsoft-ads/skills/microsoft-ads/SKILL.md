---
name: microsoft-ads
description: Work with Microsoft Advertising (Bing Ads) through Markifact. Use for Microsoft Ads reports, account audits, search terms and negatives, keyword research, Google Ads imports, recommendations, and changes to campaigns, ad groups, keywords, budgets, bids and ads.
---

# Microsoft Ads

Use the Markifact tools for every Microsoft Ads task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, field name or metric name.

## Pick the account

1. Run `microsoft_ads_select_accounts` to list the accounts the connection can reach, and match the user's account name by substring.
2. Pass the chosen account in every later call.

## Reports

- Use `microsoft_ads_get_report` for performance data. Check column names with `microsoft_ads_list_report_fields` first.
- Resolve the date range before running, and say which range you used.
- Recent changes made in the account come from `microsoft_ads_get_account_history`.

## Audits

A useful first audit covers:

- **Wasted spend:** search terms with cost and no conversions, as candidate negatives
- **Budgets:** campaigns limited by budget, from `microsoft_ads_get_budget_opportunities`
- **Recommendations:** Microsoft's suggestions from `microsoft_ads_list_recommendations`
- **Tracking:** UET tags and conversion goals

Present findings as a short table with the numbers, then propose changes. Do not make changes during an audit unless the user asks.

## Changes

- Prefer the dedicated operation, such as `microsoft_ads_update_campaign_budget`, `microsoft_ads_update_keyword_bid`, `microsoft_ads_update_campaign_status` or `microsoft_ads_add_negative_keywords_to_campaigns`.
- Use `microsoft_ads_update_campaign`, `microsoft_ads_update_ad_group` or `microsoft_ads_update_ad` only when no dedicated operation covers the change.
- New campaigns and ad groups start paused unless the user asks otherwise. Say so when you create one.
- Every change runs through `run_write_operation`. Before it, tell the user the account, the entity, the current value and the new value, and wait for their confirmation. After a change, read the entity back to confirm the new state.

## Google Ads import and keyword research

- Copy campaigns from Google Ads with `microsoft_ads_create_import_job`, then check what came over with `microsoft_ads_get_import_results`.
- Find keyword ideas with `microsoft_ads_get_keyword_ideas`, and bids and traffic with `microsoft_ads_get_keyword_bid_estimates` and `microsoft_ads_get_keyword_traffic_estimates`. Look up locations with `microsoft_ads_search_locations`.
