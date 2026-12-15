---
name: linkedin-ads
description: Work with LinkedIn Ads (Campaign Manager) through Markifact. Use for LinkedIn Ads reports and demographics, account audits, lead gen forms, audience sizing, and changes to campaign groups, campaigns, ads, budgets and bids.
---

# LinkedIn Ads

Use the Markifact tools for every LinkedIn Ads task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, field name or metric name.

## Pick the account

1. Run `linkedin_ads_select_accounts` to list the ad accounts the connection can reach, and match the user's account name by substring.
2. Pass the chosen account in every later call.
3. Markifact names follow other ad platforms: a Markifact campaign is a LinkedIn campaign group, and a Markifact ad set is a LinkedIn campaign. Use LinkedIn's terms when you talk to the user.

## Reports

- Use `linkedin_ads_get_report` for performance data. Check metric and breakdown names with `linkedin_ads_list_report_fields` first.
- Demographic breakdowns (job function, seniority, industry, company size) come one per report.
- Resolve the date range before running, and say which range you used.

## Audits

A useful first audit covers:

- **Wasted spend:** campaigns with spend and no leads or conversions
- **Audience:** audience size from `linkedin_ads_get_audience_count`; LinkedIn hides counts under 300 members
- **Bids:** current bids against `linkedin_ads_get_bid_recommendations`
- **Creative:** ads with falling click-through rate

Present findings as a short table with the numbers, then propose changes. Do not make changes during an audit unless the user asks.

## Changes

- Prefer the dedicated operation, such as `linkedin_ads_update_campaign_budget`, `linkedin_ads_update_adset_budget`, `linkedin_ads_update_adset_status` or `linkedin_ads_update_ad_status`.
- Use `linkedin_ads_update_campaign`, `linkedin_ads_update_adset` or `linkedin_ads_update_ad` only when no dedicated operation covers the change.
- New campaign groups start as drafts and new campaigns start paused unless the user asks otherwise. Say so when you create one.
- Every change runs through `run_write_operation`. Before it, tell the user the account, the entity, the current value and the new value, and wait for their confirmation. After a change, read the entity back to confirm the new state.

## Ads and leads

- Create ads with the format operation, such as `linkedin_ads_create_image_ad`, `linkedin_ads_create_video_ad`, `linkedin_ads_create_document_ad` or `linkedin_ads_create_ad_from_post`. Upload images and videos with `upload_media` first.
- Build lead gen forms with `linkedin_ads_create_lead_form` and update them with `linkedin_ads_update_lead_form`. Lead downloads are not available through Markifact; leads come from Campaign Manager.
- Look up targeting facets and values with `linkedin_ads_search_targeting`.
