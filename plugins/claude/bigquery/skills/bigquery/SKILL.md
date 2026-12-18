---
name: bigquery
description: Work in Google BigQuery through Markifact. Use for listing projects, datasets and tables, reading table schemas, running SQL queries including on GA4 exports, creating datasets and tables, and inserting rows.
---

# BigQuery

Use the Markifact tools for every BigQuery task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, field name or metric name.

Start with `bigquery_select_projects` and pick the user's project.

## Explore before writing SQL

| Task | Operation |
|---|---|
| Projects | `bigquery_select_projects` |
| Datasets in a project | `bigquery_list_datasets` |
| Tables in a dataset | `bigquery_list_tables` |
| Columns and types of a table | `bigquery_get_table_schema` |
| Run SQL | `bigquery_run_query` |

- Read the schema before writing a query, and name tables in full: `project.dataset.table` in backticks.
- BigQuery bills the user's project for the data each query scans. Select only the columns needed, filter on the date or partition column, and add a LIMIT while exploring.
- A GA4 export sits in a dataset named `analytics_` plus the property ID, with one `events_YYYYMMDD` table per day; query a range with `events_*` and a `_TABLE_SUFFIX` filter.
- A service account connection sees only the datasets and tables it was granted; an empty list or a permission error usually means a missing grant, not a missing dataset.

## Changes

- `bigquery_create_dataset`, `bigquery_create_table` and `bigquery_insert_rows` run through `run_write_operation`. Before each one, tell the user the project, dataset and table and exactly what will be created or inserted, and wait for their confirmation.
- `bigquery_create_table` can detect the schema from sample rows; prefer that unless the user gave column types.
- `bigquery_run_query` has an `enable_write_mode` input for SQL that changes data, such as INSERT, UPDATE, DELETE, MERGE, CREATE or DROP. Never set it unless the user has read the exact statement and confirmed it. Prefer `bigquery_insert_rows` and `bigquery_create_table` for adding data.

Present query results as a short table, and say which project, tables and date range they came from.
