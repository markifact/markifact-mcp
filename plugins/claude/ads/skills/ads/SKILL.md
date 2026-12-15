---
name: ads
description: Run paid ads across platforms through Markifact. Use for reports and audits that cover one or several ad platforms, such as Google Ads, Meta Ads, TikTok Ads, LinkedIn Ads and Microsoft Ads, and for creating or changing campaigns, ads, budgets, bids, keywords and audiences.
---

# Ads

Use the Markifact tools for every ads task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, field name or metric name.

## Platforms

Each ad platform has its own operations, and their IDs start with the platform's prefix:

| Platform | Prefix |
|---|---|
| Google Ads | `gads_` |
| Meta Ads (Facebook and Instagram) | `meta_ads_` |
| Microsoft Ads | `microsoft_ads_` |
| TikTok Ads | `tiktok_ads_` |
| LinkedIn Ads | `linkedin_ads_` |
| X Ads | `x_ads_` |
| Snapchat Ads | `snapchat_ads_` |
| Reddit Ads | `reddit_ads_` |
| Pinterest Ads | `pinterest_ads_` |
| Amazon Ads | `amazon_ads_` |
| Spotify Ads | `spotify_ads_` |
| OpenAI Ads | `openai_ads_` |
| Apple Ads | `apple_ads_` |
| DV360 | `dv360_` |

Name the platform in every `find_operations` query, such as `TikTok Ads create campaign`. If the user did not say which platforms they use, call `list_connections` and work with the ad platforms they have connected.

## Pick the accounts

1. Run the platform's account operation, such as `gads_select_accounts`, `meta_ads_select_accounts` or `tiktok_ads_select_accounts`, and match the user's account name by substring.
2. Pass the chosen account in every later call on that platform.
3. Read each account's currency and state amounts in it, such as "50 EUR a day".

## Reports

- Each platform has a report operation and a field list, such as `gads_get_report` with `gads_list_report_fields`, or `meta_ads_get_report` with `meta_ads_list_report_fields`. Check metric and dimension names in the field list first; they differ between platforms.
- Resolve the date range before running, and use the same range on every platform.
- For a view across platforms, run one report per platform, then put the results in one table with a row per platform and a total.
- Say what is not comparable. Platforms count conversions with their own tracking and attribution windows, so the totals are each platform's own numbers. Do not add amounts in different currencies without telling the user.

## Audits

A useful first audit covers, on each platform:

- **Wasted spend:** campaigns, ad groups or ad sets, keywords and ads with spend and no results
- **Budget pacing:** campaigns spending far below or above their budget
- **Creative fatigue:** ads with rising frequency and falling click-through rate
- **Recent changes:** the account's change history, where the platform offers it, such as `gads_get_account_history` or `meta_ads_get_account_history`

Present findings as a short table with the numbers, grouped by platform, then propose changes. Do not make changes during an audit unless the user asks.

## Changes

- Prefer the dedicated operation for the change, such as `gads_update_campaign_budget`, `meta_ads_update_adset_budget` or `meta_ads_update_ad_status`. Use a platform's general update operation only when no dedicated one covers the change.
- Platforms name the same level differently: Google Ads, Microsoft Ads and TikTok Ads have ad groups, Meta Ads has ad sets, Snapchat Ads has ad squads. Use the platform's own word with the user.
- Every change runs through `run_write_operation`. Before it, tell the user the platform, the account, the entity, the current value and the new value, and wait for their confirmation.
- When one request covers several platforms, list every change first, grouped by platform, and confirm them together before running any.
- New campaigns start paused unless the user asks otherwise. Say so when you create one.
- After a change, read the entity back to confirm the new state.

## New ads

- Upload images and videos with `upload_media`, then pass the returned media URL to the ad operation on each platform.
- The same creative can run on several platforms, but each has its own formats and text limits. Read the ad operation's inputs on each platform before reusing copy.
