---
name: pinterest-ads
description: Work with Pinterest Ads through Markifact. Use for Pinterest Ads reports, account audits, keywords, audiences, catalogs, promotions, conversion tracking, and creating or changing campaigns, ad groups, ads, budgets and statuses.
---

# Pinterest Ads

Use the Markifact tools for every Pinterest Ads task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, field name or metric name.

## Pick the account

1. Run `pinterest_ads_select_accounts` to list the ad accounts the connection can reach, and match the user's account name by substring.
2. Pass the chosen account in every later call.

## Reports

- Use `pinterest_ads_get_report` for performance data. Check metric and dimension names with `pinterest_ads_list_report_fields` first.
- Resolve the date range before running, and say which range you used.

## Audits

A useful first audit covers:

- **Wasted spend:** ad groups and ads with spend and no conversions
- **Budget pacing:** campaigns and ad groups spending far below or above budget
- **Keywords:** keywords with spend and no results, from `pinterest_ads_list_keywords`
- **Tracking:** conversion tags and events from `pinterest_ads_list_conversion_tags`

Present findings as a short table with the numbers, then propose changes. Do not make changes during an audit unless the user asks.

## Changes

- Prefer the dedicated operation, such as `pinterest_ads_update_campaign_budget`, `pinterest_ads_update_ad_group_budget`, `pinterest_ads_update_campaign_status`, `pinterest_ads_update_ad_group_status` or `pinterest_ads_update_ad_status`.
- Use `pinterest_ads_update_campaign`, `pinterest_ads_update_ad_group` or `pinterest_ads_update_ad` only when no dedicated operation covers the change.
- New campaigns and ad groups start paused unless the user asks otherwise. Say so when you create one.
- Every change runs through `run_write_operation`. Before it, tell the user the account, the entity, the current value and the new value, and wait for their confirmation. After a change, read the entity back to confirm the new state.

## Ads, audiences and catalogs

- Upload images and videos with `upload_media`, then create ads with `pinterest_ads_create_single_image_ad`, `pinterest_ads_create_video_ad` or `pinterest_ads_create_carousel_ad`. Promote an existing Pin with `pinterest_ads_create_ad_from_pin`, after finding it with `pinterest_ads_list_boards` and `pinterest_ads_list_pins`.
- Preview ads with `pinterest_ads_generate_ad_previews`.
- Manage keywords with `pinterest_ads_create_keywords` and `pinterest_ads_update_keywords`, audiences with `pinterest_ads_create_audience`, and look up targeting with `pinterest_ads_search_targeting`.
- Shopping campaigns use `pinterest_ads_list_catalogs` and `pinterest_ads_list_product_groups`; promotions use `pinterest_ads_create_promotions`.
