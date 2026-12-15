---
name: spotify-ads
description: Work with Spotify Ads through Markifact. Use for Spotify Ads reports, account audits, audiences and targeting, and creating or changing campaigns, ad sets, audio, video and display ads, budgets and statuses.
---

# Spotify Ads

Use the Markifact tools for every Spotify Ads task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, field name or metric name.

## Pick the account

1. Run `spotify_ads_select_accounts` to list the ad accounts the connection can reach, and match the user's account name by substring.
2. Pass the chosen account in every later call.

## Reports

- Use `spotify_ads_get_report` for performance data. Check metric and dimension names with `spotify_ads_list_report_fields` first.
- Resolve the date range before running, and say which range you used.
- Recent changes made in the account come from `spotify_ads_get_account_history`.

## Audits

A useful first audit covers:

- **Wasted spend:** ad sets with spend and few clicks or listens
- **Completion:** ads with a low completion rate
- **Budget pacing:** ad sets spending far below or above budget

Present findings as a short table with the numbers, then propose changes. Do not make changes during an audit unless the user asks.

## Changes

- Prefer the dedicated operation, such as `spotify_ads_update_ad_set_budget`, `spotify_ads_update_campaign_status`, `spotify_ads_update_ad_set_status` or `spotify_ads_update_ad_status`.
- Use `spotify_ads_update_campaign`, `spotify_ads_update_ad_set` or `spotify_ads_update_ad` only when no dedicated operation covers the change.
- Create ad sets with delivery off unless the user asks to go live, and say so. Start times must be at least 15 minutes ahead.
- Every change runs through `run_write_operation`. Before it, tell the user the account, the entity, the current value and the new value, and wait for their confirmation. After a change, read the entity back to confirm the new state.

## Ads and audiences

- Upload audio, images and video with `spotify_ads_upload_media`, then create ads with `spotify_ads_create_audio_ad`, `spotify_ads_create_video_ad`, `spotify_ads_create_display_ad` or `spotify_ads_create_carousel_ad`.
- Look up targeting with `spotify_ads_search_targeting`, and manage audiences with `spotify_ads_create_audience` and `spotify_ads_update_audience`.
- Podcast shows from `spotify_ads_list_podcast_shows` are for discovery only; they cannot be targeted.
