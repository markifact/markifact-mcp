---
name: tiktok-ads
description: Work with TikTok Ads through Markifact. Use for TikTok Ads reports, GMV Max reports, account audits, creative reviews, pixels, leads, and changes to campaigns, ad groups, ads, budgets and statuses.
---

# TikTok Ads

Use the Markifact tools for every TikTok Ads task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, field name or metric name.

## Pick the account

1. Run `tiktok_ads_select_accounts` to list the advertiser accounts the connection can reach, and match the user's account name by substring.
2. Pass the chosen account in every later call.

## Reports

- Use `tiktok_ads_get_report` for performance data. Check metric and dimension names with `tiktok_ads_list_report_fields` first.
- Use `tiktok_ads_get_gmv_max_report` for TikTok Shop GMV Max campaigns.
- Resolve the date range before running, and say which range you used.

## Audits

A useful first audit covers:

- **Wasted spend:** ad groups and ads with spend and no conversions
- **Creative fatigue:** ads with falling click-through rate or video completion
- **Budget pacing:** campaigns and ad groups spending far below or above budget
- **Tracking:** pixel events from `tiktok_ads_get_pixel_stats`

Present findings as a short table with the numbers, then propose changes. Do not make changes during an audit unless the user asks.

## Changes

- Prefer the dedicated operation, such as `tiktok_ads_update_campaign_budget`, `tiktok_ads_update_ad_group_budget`, `tiktok_ads_update_ad_group_status` or `tiktok_ads_update_ad_status`.
- Use `tiktok_ads_update_campaign`, `tiktok_ads_update_ad_group` or `tiktok_ads_update_ad` only when no dedicated operation covers the change.
- New campaigns and ad groups start paused unless the user asks otherwise. Say so when you create one.
- Every change runs through `run_write_operation`. Before it, tell the user the account, the entity, the current value and the new value, and wait for their confirmation. After a change, read the entity back to confirm the new state.

## Ads and leads

- Upload images and videos with `upload_media`, then create ads with `tiktok_ads_create_video_ad`, `tiktok_ads_create_image_ad` or `tiktok_ads_create_ad_from_post`.
- Find the identity to post as with `tiktok_ads_list_identities`, and look up targeting with `tiktok_ads_search_targeting`.
- Download leads with `tiktok_ads_retrieve_leads`.
