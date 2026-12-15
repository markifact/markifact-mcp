---
name: google-analytics
description: Work with Google Analytics 4 (GA4) through Markifact. Use for GA4 reports, funnels, real-time data, tracking audits, and changes to key events, custom dimensions and metrics, audiences, data streams and property settings.
---

# Google Analytics 4

Use the Markifact tools for every GA4 task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, dimension name or metric name.

## Pick the property

1. Run `ga4_select_accounts` to list the accounts and properties the connection can reach, and match the user's property name by substring.
2. Pass the chosen property in every later call.

## Reports

- Use `ga4_get_report` for traffic, acquisition, engagement, conversion and revenue data. Check dimension and metric names with `ga4_list_report_fields` first.
- Resolve the date range before running, and say which range you used.
- Use `ga4_get_funnel_report` for step-by-step funnels and drop-off, and `ga4_get_realtime_report` for the last 30 minutes.
- Property configuration comes from `ga4_get_property_settings`; recent admin changes come from `ga4_get_account_history`.

## Tracking audits

A useful first audit covers:

- **Key events:** which events count as key events, and whether they fire
- **Attribution and sources:** traffic landing in unassigned or direct that should have a source
- **Custom definitions:** custom dimensions and metrics that are defined but unused, or used but undefined
- **Settings:** data retention, Google Ads links, data streams and enhanced measurement

Present findings as a short table with the numbers, then propose changes. Do not make changes during an audit unless the user asks.

## Changes

- Prefer the dedicated operation for the change, such as `ga4_manage_key_events`, `ga4_manage_custom_dimensions`, `ga4_manage_custom_metrics`, `ga4_manage_audiences`, `ga4_update_data_retention` or `ga4_update_web_stream_settings`.
- Use `ga4_admin_request` only when no dedicated operation covers the change.
- Every change runs through `run_write_operation`. Before it, tell the user the property, what will change, and the current and new values, and wait for their confirmation.
- Archived custom dimensions and metrics cannot be restored, so confirm before archiving.
- After a change, read the setting back to confirm the new state.
