---
name: x-ads
description: Work with X Ads (Twitter Ads) through Markifact. Use for X Ads reports, reach, account audits, keyword and targeting research, audiences, and changes to campaigns, ad groups, ads, budgets and targeting.
---

# X Ads

Use the Markifact tools for every X Ads task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, field name or metric name.

## Pick the account

1. Run `x_ads_select_accounts` to list the ad accounts the connection can reach, and match the user's account name by substring.
2. Pass the chosen account in every later call.

## Reports

- Use `x_ads_get_report` for performance data. Check metric names with `x_ads_list_report_fields` first. Use `x_ads_get_reach_report` for reach and frequency.
- Resolve the date range before running, and say which range you used.
- Recent changes made in the account come from `x_ads_get_account_history`.

## Audits

A useful first audit covers:

- **Wasted spend:** ad groups and ads with spend and no clicks or conversions
- **Budget pacing:** campaigns and ad groups spending far below or above budget
- **Targeting:** keywords and audiences per ad group, from `x_ads_list_targeting`

Present findings as a short table with the numbers, then propose changes. Do not make changes during an audit unless the user asks.

## Changes

- Prefer the dedicated operation, such as `x_ads_update_campaign_budget`, `x_ads_update_ad_group_budget`, `x_ads_update_ad_group_status` or `x_ads_set_targeting`.
- Use `x_ads_update_campaign` or `x_ads_update_ad_group` only when no dedicated operation covers the change.
- New campaigns and ad groups start paused unless the user asks otherwise. Say so when you create one.
- Every change runs through `run_write_operation`. Before it, tell the user the account, the entity, the current value and the new value, and wait for their confirmation. After a change, read the entity back to confirm the new state.

## Ads, targeting and audiences

- Upload images and videos with `upload_media`, then create ads with `x_ads_create_text_ad`, `x_ads_create_image_ad`, `x_ads_create_video_ad`, `x_ads_create_carousel_ad` or `x_ads_create_ad_from_post`.
- Research keywords and targeting with `x_ads_get_keyword_insights`, `x_ads_get_targeting_suggestions` and `x_ads_search_targeting`.
- Manage audiences with `x_ads_create_audience`, `x_ads_add_users_to_audience` and `x_ads_share_audience`.
