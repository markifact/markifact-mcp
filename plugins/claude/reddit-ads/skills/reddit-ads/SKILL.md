---
name: reddit-ads
description: Work with Reddit Ads through Markifact. Use for Reddit Ads reports, account audits, community, interest and keyword targeting, audience forecasts, custom audiences, pixels and conversions, and creating or changing campaigns, ad groups, ads, budgets and statuses.
---

# Reddit Ads

Use the Markifact tools for every Reddit Ads task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, field name or metric name.

## Pick the account

1. Run `reddit_ads_select_accounts` to list the ad accounts the connection can reach, and match the user's account name by substring.
2. Pass the chosen account in every later call.

## Reports

- Use `reddit_ads_get_report` for performance data. Check metric and breakdown names with `reddit_ads_list_report_fields` first.
- Resolve the date range before running, and say which range you used.
- Recent changes made in the account come from `reddit_ads_get_account_history`.

## Audits

A useful first audit covers:

- **Wasted spend:** ad groups and ads with spend and no conversions
- **Targeting:** communities and keywords that spend without results
- **Tracking:** when the pixel last fired, from `reddit_ads_get_pixel_last_fired_at`

Present findings as a short table with the numbers, then propose changes. Do not make changes during an audit unless the user asks.

## Changes

- Prefer the dedicated operation, such as `reddit_ads_update_ad_group_budget`, `reddit_ads_update_campaign_status`, `reddit_ads_update_ad_group_status` or `reddit_ads_update_ad_status`.
- Use `reddit_ads_update_campaign`, `reddit_ads_update_ad_group` or `reddit_ads_update_ad` only when no dedicated operation covers the change.
- New campaigns and ad groups start paused unless the user asks otherwise. Say so when you create one.
- Every change runs through `run_write_operation`. Before it, tell the user the account, the entity, the current value and the new value, and wait for their confirmation. After a change, read the entity back to confirm the new state.

## Targeting

- Find communities with `reddit_ads_search_communities` and `reddit_ads_suggest_communities`, interests with `reddit_ads_list_interests`, and keywords with `reddit_ads_suggest_keywords` and `reddit_ads_validate_keywords`.
- Check the audience size before launch with `reddit_ads_forecast_audience`.

## Ads and audiences

- Upload images and videos with `upload_media`, then create ads with `reddit_ads_create_single_image_ad`, `reddit_ads_create_video_ad`, `reddit_ads_create_carousel_ad` or `reddit_ads_create_text_ad`. Text ads cannot carry a link or a call to action.
- Manage custom audiences with `reddit_ads_create_custom_audience` and `reddit_ads_update_custom_audience_users`.
