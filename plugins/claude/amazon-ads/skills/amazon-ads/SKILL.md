---
name: amazon-ads
description: Work with Amazon Ads through Markifact. Use for Sponsored Products, Sponsored Brands and Sponsored Display reports, ACoS and search term audits, keyword and bid recommendations, and changes to campaigns, ad groups, targets, budgets, portfolios and budget rules.
---

# Amazon Ads

Use the Markifact tools for every Amazon Ads task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, field name or metric name.

## Pick the profile

1. Run `amazon_ads_select_accounts` to list the advertising profiles the connection can reach (one per marketplace), and match the user's account and country.
2. Pass the chosen profile in every later call.

## Reports

- Use `amazon_ads_get_report` for performance data. Check report types and columns with `amazon_ads_list_report_fields` first.
- Amazon builds reports in the background and can take a long time, so ask for only the columns and dates you need.
- Resolve the date range before running, and say which range you used.
- Recent changes made in the account come from `amazon_ads_get_change_history`.

## Audits

A useful first audit covers:

- **ACoS:** campaigns, keywords and targets with high advertising cost of sales
- **Search terms:** converting terms to add as keywords, and spending terms with no sales to negate
- **Budgets:** campaigns running out of budget, from `amazon_ads_get_budget_usage`
- **Bids:** current bids against `amazon_ads_get_bid_recommendations`

Present findings as a short table with the numbers, then propose changes. Do not make changes during an audit unless the user asks.

## Changes

- Prefer the dedicated operation, such as `amazon_ads_update_campaign_budget`, `amazon_ads_update_campaign_status`, `amazon_ads_update_ad_group_status` or `amazon_ads_update_targets`.
- Use `amazon_ads_update_campaign` or `amazon_ads_update_ad_group` only when no dedicated operation covers the change.
- New campaigns and ad groups start paused unless the user asks otherwise. Say so when you create one.
- Every change runs through `run_write_operation`. Before it, tell the user the account, the entity, the current value and the new value, and wait for their confirmation. After a change, read the entity back to confirm the new state.

## Research and structure

- Find keywords with `amazon_ads_get_keyword_recommendations`, and check that products can be advertised with `amazon_ads_check_product_eligibility`.
- Group campaigns with portfolios (`amazon_ads_create_portfolio`), and automate budgets with `amazon_ads_create_budget_rule`.
