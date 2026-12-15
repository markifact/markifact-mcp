---
name: snapchat-ads
description: Work with Snapchat Ads through Markifact. Use for Snapchat Ads reports, account audits, pixel events, audiences, lead forms and leads, and changes to campaigns, ad squads, ads, budgets and statuses.
---

# Snapchat Ads

Use the Markifact tools for every Snapchat Ads task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, field name or metric name.

## Pick the account

1. Run `snapchat_ads_select_accounts` to list the ad accounts the connection can reach, and match the user's account name by substring.
2. Pass the chosen account in every later call.

## Reports

- Use `snapchat_ads_get_report` for performance data. Check metric names with `snapchat_ads_list_report_fields` first.
- Resolve the date range and the attribution windows before running, and say which you used.
- Recent changes made in the account come from `snapchat_ads_get_account_history`.

## Audits

A useful first audit covers:

- **Wasted spend:** ad squads and ads with spend and no conversions
- **Budget pacing:** campaigns and ad squads spending far below or above budget
- **Tracking:** pixel events from `snapchat_ads_get_pixel_stats`

Present findings as a short table with the numbers, then propose changes. Do not make changes during an audit unless the user asks.

## Changes

- Prefer the dedicated operation, such as `snapchat_ads_update_campaign_budget`, `snapchat_ads_update_ad_squad_budget`, `snapchat_ads_update_ad_squad_status` or `snapchat_ads_update_ad_status`.
- Use `snapchat_ads_update_campaign`, `snapchat_ads_update_ad_squad` or `snapchat_ads_update_ad` only when no dedicated operation covers the change.
- New campaigns and ad squads start paused unless the user asks otherwise. Say so when you create one.
- Every change runs through `run_write_operation`. Before it, tell the user the account, the entity, the current value and the new value, and wait for their confirmation. After a change, read the entity back to confirm the new state.

## Ads, audiences and leads

- Upload images and videos with `upload_media`, then create ads with `snapchat_ads_create_single_image_ad`, `snapchat_ads_create_video_ad`, `snapchat_ads_create_story_ad` or `snapchat_ads_create_collection_ad`.
- Manage audiences with `snapchat_ads_create_audience` and `snapchat_ads_add_users_to_audience`, and look up targeting with `snapchat_ads_search_targeting`.
- Build lead forms with `snapchat_ads_create_lead_form` and download leads with `snapchat_ads_retrieve_leads`.
