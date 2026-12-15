---
name: openai-ads
description: Work with OpenAI Ads (ads in ChatGPT) through Markifact. Use for OpenAI Ads reports, account audits, product feeds, pixels, audiences, and creating or changing campaigns, ad groups, ads, budgets and bids.
---

# OpenAI Ads

Use the Markifact tools for every OpenAI Ads task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, field name or metric name.

## Pick the account

1. Each OpenAI Ads connection is one ad account. Run `openai_ads_get_ad_account` to confirm which account you are working in.
2. If the user has several OpenAI Ads connections, use `list_connections` and pass the right connection in every call.

## Reports

- Use `openai_ads_get_report` for performance data. Check metric and dimension names with `openai_ads_list_report_fields` first.
- Resolve the date range before running, and say which range you used.
- Recent changes made in the account come from `openai_ads_get_account_history`.

## Audits

A useful first audit covers:

- **Wasted spend:** ad groups and ads with spend and no conversions
- **Serving issues:** campaigns that are not serving, from `openai_ads_list_campaigns`
- **Tracking:** pixel events from `openai_ads_get_pixel_events`
- **Landing pages:** how OpenAI crawled an ad's landing page, from `openai_ads_get_landing_page_crawl`

Present findings as a short table with the numbers, then propose changes. Do not make changes during an audit unless the user asks.

## Changes

- Prefer the dedicated operation, such as `openai_ads_update_campaign_budget`, `openai_ads_update_ad_group_bid`, `openai_ads_update_campaign_status`, `openai_ads_update_ad_group_status` or `openai_ads_update_ad_status`.
- Use `openai_ads_update_campaign`, `openai_ads_update_ad_group`, `openai_ads_update_ad` or `openai_ads_bulk_mutate` only when no dedicated operation covers the change.
- Create campaigns and ad groups as paused unless the user asks to go live. Say so when you create one.
- Budget minimums differ per account, so let OpenAI's answer decide; never state a minimum yourself.
- Every change runs through `run_write_operation`. Before it, tell the user the account, the entity, the current value and the new value, and wait for their confirmation. After a change, read the entity back to confirm the new state.

## Ads, audiences and feeds

- Upload images with `openai_ads_upload_media`, create ads with `openai_ads_create_ad`, and check them with `openai_ads_preview_ad`.
- Steer where ads appear with `openai_ads_update_ad_group_context_hints`, and find locations with `openai_ads_search_geo`.
- Manage audiences with `openai_ads_create_custom_audience` and `openai_ads_update_custom_audience_users`, and tracking with `openai_ads_create_pixel` and `openai_ads_create_conversion_event`.
- Manage product feeds with `openai_ads_create_product_feed`, `openai_ads_update_feed_products` and `openai_ads_list_feed_product_reviews`.
