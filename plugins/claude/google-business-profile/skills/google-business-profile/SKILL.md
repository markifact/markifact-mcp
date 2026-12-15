---
name: google-business-profile
description: Work with Google Business Profile through Markifact. Use for local performance reports, reviews and replies, posts, questions, photos, and updates to hours, attributes and business details across one or many locations.
---

# Google Business Profile

Use the Markifact tools for every Google Business Profile task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, field name or metric name.

## Pick the location

1. Run `business_profile_select_accounts` to list the accounts and locations the connection can reach, and match the user's business and location by name or address.
2. Pass the chosen location in every later call. For several locations, repeat per location and say which ones you covered.

## Reports

- Use `business_profile_get_report` for searches, views, calls, direction requests and website clicks. Check metric names with `business_profile_list_report_fields` first.
- Resolve the date range before running, and say which range you used.

## Audits

A useful first audit covers:

- **Reviews:** unanswered reviews from `business_profile_list_reviews`, newest and lowest rated first
- **Profile completeness:** hours, attributes and categories from `business_profile_get_location_info`
- **Activity:** recent posts and photos
- **Status:** verification and suspension status from `business_profile_check_location_status`

Present findings as a short table, then propose changes.

## Changes

- Reply to reviews with `business_profile_reply_to_review`. Draft the reply, show it to the user, and post only after they approve the exact text.
- Publish posts with `business_profile_publish_post`, upload photos with `business_profile_upload_photo`, and answer questions with `business_profile_answer_question`.
- Update hours with `business_profile_update_hours` and other details with `business_profile_update_location`. Name, address and categories are not changed through these operations, because Google may ask the business to verify again.
- Every change runs through `run_write_operation`. Before it, tell the user the location and exactly what will be published or changed, and wait for their confirmation.
