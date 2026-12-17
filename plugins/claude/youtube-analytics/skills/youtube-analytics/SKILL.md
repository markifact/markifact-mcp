---
name: youtube-analytics
description: Report on a YouTube channel through Markifact. Use for YouTube Analytics reports on views, watch time, subscribers and engagement, broken down by video, date, country, traffic source, search term, device or audience, and for public details of any YouTube video.
---

# YouTube Analytics

Use the Markifact tools for every YouTube Analytics task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, field name or metric name.

This plugin reads analytics only. It cannot upload, edit or delete videos.

## Reports

- `youtube_get_report` reports on the connected channel: views, watch time, average view duration, likes, comments, shares, subscribers gained and lost, and the channel's lifetime totals.
- Check metric and dimension names with `youtube_list_report_fields` first. Pair the video dimension with another one, such as traffic source or search term, to get it per video.
- YouTube allows only some combinations. A list of top videos or top cities needs a sort on one of the requested metrics and a row limit. Most breakdowns cannot be combined: video works with any one of them, and device with operating system, and age with gender, work together. When YouTube refuses a combination, its error says which rule applies; adjust the report and run it again.
- Revenue is not available.
- `youtube_get_video_details` reads public details for up to 500 videos per run from their ids or links, including other channels' videos, and needs no connection.

A useful first review covers:

- **Top videos:** views, watch time and subscribers gained
- **Discovery:** traffic sources and the search terms behind the top videos
- **Audience:** countries, devices, age and gender
- **Trend:** views and subscribers by week

Present findings as a short table with the numbers, then suggest what to make next.
