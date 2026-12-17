---
name: linkedin
description: Work with organic LinkedIn through Markifact. Use for publishing posts, comments and replies as the member or a Company Page, for Company Page and personal profile analytics, for listing Company Page posts and comments, and for reading public LinkedIn profiles.
---

# LinkedIn

Use the Markifact tools for every LinkedIn task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, field name or metric name.

This plugin covers organic LinkedIn. For LinkedIn ads, use the operations starting with `linkedin_ads_`.

## Pick the author

1. Run `linkedin_select_pages` to list the Company Pages the connected member manages, plus the member's own profile (id `me`).
2. Ask whether the user means their personal profile or a Company Page, and pass that id as the page or author in every later call. There is no default author.

## Reports

- Company Page: `linkedin_get_page_report` for daily followers, page views, button clicks and post engagement, lifetime totals per post, or followers and page views by country, industry, job function and seniority.
- Personal profile: `linkedin_get_profile_report` for impressions, members reached, reactions, comments, reposts and followers. It covers only the connected member's own profile.
- Check metric and dimension names with `linkedin_list_report_fields` first.

## Posts and comments

- `linkedin_list_posts` lists a Company Page's organic posts, with lifetime statistics when asked. LinkedIn does not let any app list a personal profile's own posts.
- `linkedin_list_comments` reads comments and replies on Company Page posts. Comments on personal profile posts cannot be read.
- `linkedin_get_profile_posts`, `linkedin_get_profile_reactions` and `linkedin_get_profile_details` read any public personal profile by username and need no connection.

## Publishing

- Publish with `linkedin_publish_post`: text, a link card, one image or 2 to 20 images, a video, a document shown as a swipeable carousel, or a repost.
- Upload the user's files with `upload_media` first. Google Drive links work when sharing is set to anyone with the link.
- Posts go live immediately and are public by default. To post later, the user can run this from a scheduled workflow in the Markifact app.
- Comment or reply with `linkedin_create_comment`. Delete a post with `linkedin_delete_post`; this cannot be undone.
- Every post, comment and deletion runs through `run_write_operation`. Before it, show the user the author, the full text and any media, and wait for their confirmation.
