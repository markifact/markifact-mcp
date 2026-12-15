---
name: facebook-ads
description: Work with Facebook Ads (Meta Ads Manager, including Instagram ads) through Markifact. Use for Facebook Ads reports, account audits, creative fatigue and wasted spend reviews, audiences, lead forms, and changes to campaigns, ad sets, ads, budgets and bids.
---

# Facebook Ads

Facebook Ads run in Meta Ads Manager, so their operation IDs start with `meta_ads_` or `meta_`.

Use the Markifact tools for every Facebook Ads task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, field name or metric name.

## Pick the account

1. Run `meta_ads_select_accounts` to list the ad accounts the connection can reach, and match the user's account name by substring.
2. Pass the chosen account in every later call.
3. Read the account currency from `meta_ads_get_account_details` or the report, and state amounts in it, such as "50 EUR a day". Pass amounts as they appear in Ads Manager; Markifact converts them for Meta.

## Reports

- Use `meta_ads_get_report` for performance data. Check metric and breakdown names with `meta_ads_list_report_fields` first.
- Resolve the date range before running, and say which range you used.
- Current settings of campaigns and ad sets come from `meta_ads_get_campaign_settings` and `meta_ads_get_adset_settings`.
- Recent changes made in the account come from `meta_ads_get_account_history`.

## Audits

A useful first audit covers:

- **Wasted spend:** ad sets and ads with spend and no results
- **Creative fatigue:** ads with rising frequency and falling click-through rate
- **Budget pacing:** campaigns and ad sets spending far below or above their budget
- **Structure:** paused or limited ad sets, ad sets with one ad, overlapping audiences

Present findings as a short table with the numbers, then propose changes. Do not make changes during an audit unless the user asks.

## Changes

- Prefer the dedicated operation for the change, such as `meta_ads_update_adset_budget`, `meta_ads_update_campaign_budget`, `meta_ads_update_adset_status` or `meta_ads_update_ad_status`.
- Use `meta_ads_update_adset` or `meta_ads_update_campaign` only when no dedicated operation covers the change.
- Every change runs through `run_write_operation`. Before it, tell the user the account, the entity, the current value and the new value, and wait for their confirmation.
- New campaigns and ad sets start paused unless the user asks otherwise. Say so when you create one.
- After a change, read the entity back to confirm the new state.

## Ads and audiences

- Upload images and videos with `upload_media`, then pass the returned media URL to the ad operation, such as `meta_ads_create_single_image_ad`, `meta_ads_create_single_video_ad` or `meta_ads_create_carousel_ad`.
- Build audiences with `meta_create_custom_audience` and `meta_create_lookalike_audience`, and look up interests and locations with `meta_ads_search_targeting`.
- Download leads from lead forms with `meta_retrieve_leads`.
