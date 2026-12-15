---
name: instagram
description: Work with organic Instagram through Markifact. Use for publishing posts, carousels, reels, trial reels and stories to Instagram Business and Creator accounts, and for account and post performance reports with views, reach, engagement, followers and audience demographics.
---

# Instagram

Use the Markifact tools for every Instagram task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, field name or metric name.

This plugin covers organic Instagram. For Instagram ads, use the operations starting with `meta_ads_`.

## Pick the account

1. Run `instagram_select_accounts` to list the Instagram Business and Creator accounts the connection can reach, and match the user's account by name or username.
2. Pass the chosen account in every later call.

## Reports

- Account level: `instagram_get_account_performance` for views, reach, engagement, followers and audience demographics.
- Post level: `instagram_get_posts_performance` for feed posts, reels and stories. The date range picks posts by publish date, and the metrics are lifetime totals. Story insights are available for 24 hours after the story goes up.
- Check metric and dimension names with `instagram_list_report_fields` first.
- Views are content views, not profile visits. Demographics are hidden for small audiences.

A useful first review covers:

- **Top content:** posts and reels with the most views, reach and engagement, and what they have in common
- **Formats:** reels against carousels against single images
- **Timing:** which publish days and times did best
- **Audience:** follower growth and who the followers are

Present findings as a short table with the numbers, then suggest what to post next.

## Publishing

- Publish with `instagram_publish_post`. Post types: a single image, a carousel of 2 to 10 images and videos, a reel, or a story of one image or one video.
- Upload the user's files with `upload_media` first. Google Drive links work when sharing is set to anyone with the link. Feed images must be JPEG.
- Reels can stay out of the main feed, or go out as trial reels that are shown to non-followers first.
- Captions are up to 2,200 characters. Stories take no caption.
- Instagram has no scheduling. To post later, the user can run this from a scheduled workflow in the Markifact app.
- A published post cannot be deleted or have its caption edited through Markifact, so get it right first.
- Every post runs through `run_write_operation`. Before it, show the user the account, the post type, the full caption and the media, and wait for their confirmation.
