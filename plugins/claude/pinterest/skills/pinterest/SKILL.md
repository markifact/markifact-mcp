---
name: pinterest
description: Work with organic Pinterest through Markifact. Use for publishing image, carousel and video pins, saving pins, managing boards and board sections, and for account and per-pin reports with impressions, saves, pin clicks and outbound clicks.
---

# Pinterest

Use the Markifact tools for every Pinterest task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, field name or metric name.

This plugin covers organic Pinterest. For Pinterest ads, use the operations starting with `pinterest_ads_`.

## Boards

- Run `pinterest_list_boards` to find the board id; publishing and saving need it. `pinterest_list_board_sections` lists a board's sections.
- `pinterest_create_board`, `pinterest_update_board` and `pinterest_delete_board` manage boards. Deleting a board deletes every pin on it.
- `pinterest_create_board_section` and `pinterest_manage_board_section` add, rename or delete sections.

## Reports

- `pinterest_get_report` gives account level daily metrics (impressions, saves, pin clicks, outbound clicks, engagement, audience) or per pin performance for a period.
- `pinterest_list_pins` lists pins with their title, description, link and board, with lifetime metrics when asked.
- Check metric and dimension names with `pinterest_list_report_fields` first.

A useful first review covers:

- **Top pins:** outbound clicks, saves and impressions
- **Boards:** which boards earn the most saves and clicks
- **Formats:** images against carousels and videos
- **Trend:** impressions and outbound clicks by week

Present findings as a short table with the numbers, then suggest what to pin next.

## Publishing

- Publish with `pinterest_publish_pin`: one image, a carousel of 2 to 5 images, or a video with a cover image. Add a title (up to 100 characters), a description (up to 800 characters, its keywords drive Pinterest search) and the destination link.
- Upload the user's files with `upload_media` first. Google Drive links work when sharing is set to anyone with the link.
- `pinterest_save_pin` saves any public pin to one of the account's boards. `pinterest_delete_pin` deletes a pin; this cannot be undone.
- Pinterest has no scheduling through Markifact, and a pin cannot be edited after publishing, so get it right first.
- Every pin, board change and deletion runs through `run_write_operation`. Before it, show the user the board, the title, description, link and media, and wait for their confirmation.
