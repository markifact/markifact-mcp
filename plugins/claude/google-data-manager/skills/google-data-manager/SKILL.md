---
name: google-data-manager
description: Upload first-party data to Google through Markifact's Google Data Manager operations. Use for Google Ads offline conversions and enhanced conversions for leads, Floodlight and Google Analytics events, adding or removing Customer Match audience members, and checking upload status.
---

# Google Data Manager

Use the Markifact tools for every Google Data Manager task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, field name or metric name.

## Operations

| Task | Operation |
|---|---|
| Google Ads offline conversions, single or bulk rows | `data_manager_upload_offline_conversions` |
| Floodlight, Google Analytics, several destinations, cart data, custom variables | `data_manager_ingest_events` |
| Add Customer Match or audience members | `data_manager_ingest_audience_members` |
| Remove audience members | `data_manager_remove_audience_members` |
| Processing status of an upload | `data_manager_get_request_status` |

## Offline conversions

- Prefer `data_manager_upload_offline_conversions` for Google Ads. It takes one conversion or rows from a source such as a Google Sheet, matched by click ID (gclid) or by email and phone, and normalizes and hashes emails and phones itself. Rows can target different accounts and conversion actions.
- The conversion action must be an upload type. Find its ID with `gads_run_gaql_query` (`SELECT conversion_action.id, conversion_action.name, conversion_action.type, conversion_action.status FROM conversion_action`); if none exists, create one with `gads_create_conversion_action`.
- Offline conversions cannot be uploaded through `gads_mutate`.

## Customer Match

- The list must exist first. Find user lists with `gads_run_gaql_query` (`SELECT user_list.id, user_list.name, user_list.type FROM user_list`).
- The Google Ads account must have accepted the Customer Match terms.
- Remove members with the same identifiers that were uploaded.

## Approval and checks

Every upload and removal runs through `run_write_operation`. Before each one, tell the user the account, the destination (conversion action or list), the row count and which identifiers are sent, and wait for their confirmation.

Processing is asynchronous. After each upload, run `data_manager_get_request_status` with the request ID it returned and report the error and warning counts.
