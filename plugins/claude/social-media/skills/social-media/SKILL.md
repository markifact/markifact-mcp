---
name: social-media
description: Run organic social media across platforms through Markifact. Use for publishing and cross-posting to Instagram, Facebook Pages, TikTok, Pinterest and LinkedIn, and for reports that compare reach, engagement, followers and top content across them and YouTube.
---

# Social Media

Use the Markifact tools for every Social Media task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, field name or metric name.

## Platforms

Each platform has its own operations, and their IDs start with the platform's prefix:

| Platform | Prefix | Publishing |
|---|---|---|
| Instagram | `instagram_` | images, carousels of up to 10, reels, trial reels, stories; captions up to 2,200 characters; feed images must be JPEG |
| Facebook Pages | `facebook_` | text, link, photo, video, reel, story; can be scheduled, except stories |
| TikTok | `tiktok_` | videos, photo posts of up to 35 images; posted directly or sent to the inbox as a draft |
| Pinterest | `pinterest_` | image, carousel of 2 to 5 images, video; needs a board |
| LinkedIn | `linkedin_` | text, link, images, video, document, repost; as the member or a Company Page |
| YouTube | `youtube_` | reports only |

Ads live under different prefixes, such as `meta_ads_`, `tiktok_ads_`, `pinterest_ads_` and `linkedin_ads_`; this plugin is about organic posts. Name the platform in every `find_operations` query, such as `TikTok publish post`. If the user did not say which platforms they use, call `list_connections` and work with the social accounts they have connected.

## Pick the accounts

Run each platform's account or page operation first, such as `instagram_select_accounts`, `facebook_select_pages`, `linkedin_select_pages` or `pinterest_list_boards`, and match what the user named.

## Reports

- Run one report per platform with the same date range, then put the results in one table with a row per platform.
- Check metric names in each platform's field list first, such as `instagram_list_report_fields` or `tiktok_list_report_fields`.
- Say what is not comparable. Each platform defines views, reach and engagement its own way, so compare trends and rankings rather than adding the numbers up.

A useful first review covers:

- **Top content:** the best posts on each platform and what they have in common
- **Formats:** video against images and carousels, per platform
- **Timing:** which days and times did best
- **Growth:** follower change on each platform

Present findings as a short table with the numbers, then suggest what to post where.

## Publishing

- Upload the user's files with `upload_media` first. Google Drive links work when sharing is set to anyone with the link. Upload once and reuse the same file on every platform.
- Adapt the post to each platform: caption length, hashtags and format differ. Show the user one plan with the text for each platform.
- Publish one platform at a time. Every post runs through `run_write_operation`; before each, show the platform, the account, the text and the media, and wait for the user's confirmation.
- Instagram and TikTok posts cannot be edited or deleted through Markifact, and Pinterest pins cannot be edited, so get them right first.
