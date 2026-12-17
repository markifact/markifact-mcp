---
name: facebook
description: Work with organic Facebook Pages through Markifact. Use for publishing, scheduling, editing and deleting Page posts, reels and stories, for listing published and scheduled posts, and for Page and post performance reports.
---

# Facebook

Use the Markifact tools for every Facebook task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, field name or metric name.

This plugin covers organic Facebook Pages. For Facebook ads, use the operations starting with `meta_ads_`.

## Pick the Page

1. Run `facebook_select_pages` to list the Pages in the user's Facebook connection, and match the user's Page by name.
2. Pass the chosen Page in every later call. Pages the user does not manage cannot be used.

## Reports

- `facebook_page_insights` reports on Page and post performance. Check metric and dimension names with `facebook_list_report_fields` first.
- `facebook_list_posts` lists recent published posts with engagement counts, or the scheduled post queue. Reaction and comment counts can be empty depending on the Page access; use `facebook_page_insights` for post metrics.

A useful first review covers:

- **Top posts:** reach and engagement, and what they have in common
- **Formats:** photos against videos and reels against links
- **Timing:** which publish days and times did best
- **Growth:** follower change over the period

Present findings as a short table with the numbers, then suggest what to post next.

## Publishing

- Publish with `facebook_publish_post`: text, a link, a photo, a video, a reel, or a 24 hour story. Posts can go out now or be scheduled; stories cannot be scheduled.
- Upload the user's files with `upload_media` first. Google Drive links work when sharing is set to anyone with the link.
- `facebook_update_post` edits the text, reschedules a scheduled post, or publishes a scheduled post now. Media cannot be changed after posting.
- `facebook_delete_post` deletes a post permanently, or cancels a scheduled one.
- Every publish, edit and deletion runs through `run_write_operation`. Before it, show the user the Page, the full text, the media and the time, and wait for their confirmation.
