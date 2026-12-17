---
name: tiktok
description: Work with organic TikTok through Markifact. Use for publishing videos and photo posts directly or as inbox drafts, for account and per-video analytics with views, reach, watch time and followers, and for audience countries, ages and active hours.
---

# TikTok

Use the Markifact tools for every TikTok task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, field name or metric name.

This plugin covers organic TikTok. For TikTok ads, use the operations starting with `tiktok_ads_`.

## Reports

- `tiktok_get_report` gives account level daily metrics (video views, profile views, followers, engagement, bio link clicks) over a date range, or lifetime metrics per video (views, reach, watch time, retention, traffic sources).
- `tiktok_list_posts` lists the posts, newest first, with caption, link and lifetime engagement.
- `tiktok_get_audience` gives follower countries, genders, ages and cities once the account has 100 or more followers, or the hours followers are active.
- Check metric and dimension names with `tiktok_list_report_fields` first. The daily followers figure is the day's net change, not the total.

A useful first review covers:

- **Top videos:** views, reach and average watch time
- **Hooks:** retention in the first seconds of the best and worst videos
- **Audience:** where followers are and when they are active
- **Growth:** daily follower change against posting days

Present findings as a short table with the numbers, then suggest what to post next.

## Publishing

- Publish with `tiktok_publish_post`: a single video, or a photo post of 1 to 35 images (JPEG or WebP).
- Two modes. `direct` posts straight to the account; call `tiktok_get_creator_info` first and use one of the privacy levels it allows. `draft` sends the post to the creator's TikTok inbox to finish in the app, and needs no creator info call.
- Captions are up to 2,200 characters. Photo posts also take a title of up to 90 characters.
- Upload the user's files with `upload_media` first. Google Drive links work when sharing is set to anyone with the link.
- TikTok offers no way to edit or delete a post from outside the app, so get it right first.
- Every post runs through `run_write_operation`. Before it, show the user the account, the mode, the privacy level, the caption and the media, and wait for their confirmation.
