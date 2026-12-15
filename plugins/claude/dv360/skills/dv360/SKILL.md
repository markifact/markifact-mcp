---
name: dv360
description: Work with Display & Video 360 (DV360) through Markifact. Use for DV360 reports, pacing and line item audits, targeting, channels, keyword and location lists, creatives, and changes to campaigns, insertion orders, line items and budgets.
---

# Display & Video 360

Use the Markifact tools for every Display & Video 360 task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, field name or metric name.

## Pick the advertiser

1. Run `dv360_select_accounts` to list the partners and advertisers the connection can reach, and match the user's advertiser by name.
2. Pass the chosen advertiser in every later call.
3. DV360 is a hierarchy: advertiser, campaign, insertion order, line item. Budgets live on insertion orders and line items.

## Reports

- Use `dv360_get_report` for performance data. Check dimension and metric names with `dv360_list_report_fields` first.
- Resolve the date range before running, and say which range you used.

## Audits

A useful first audit covers:

- **Pacing:** insertion orders and line items spending far below or above budget for the flight
- **Delivery:** active line items with no impressions
- **Targeting:** line item and advertiser targeting from `dv360_list_line_item_targeting` and `dv360_list_advertiser_targeting`
- **Brand safety:** placements to exclude, and negative keyword lists

Present findings as a short table with the numbers, then propose changes. Do not make changes during an audit unless the user asks.

## Changes

- Prefer the dedicated operation, such as `dv360_update_insertion_order_budget`, `dv360_update_line_item_budget`, `dv360_update_line_item_status` or `dv360_edit_line_item_targeting`.
- Use `dv360_update_line_item`, `dv360_update_insertion_order` or `dv360_update_campaign` only when no dedicated operation covers the change.
- New campaigns start paused, and new insertion orders and line items are created as drafts. Activate them only when the user asks.
- Every change runs through `run_write_operation`. Before it, tell the user the account, the entity, the current value and the new value, and wait for their confirmation. After a change, read the entity back to confirm the new state.

## Targeting building blocks

- Find targeting options with `dv360_search_targeting_options`.
- Manage site lists with channels (`dv360_create_channel`, `dv360_edit_channel_sites`), and keyword and location lists with `dv360_create_negative_keyword_list` and `dv360_create_location_list`.
- Upload creative files with `dv360_upload_asset`, then create the creative with `dv360_create_creative`.
