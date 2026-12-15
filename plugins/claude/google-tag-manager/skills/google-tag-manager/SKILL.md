---
name: google-tag-manager
description: Work with Google Tag Manager (GTM) through Markifact. Use for container audits, reviewing tags, triggers and variables, building tracking changes in a workspace, previewing, and creating and publishing versions, for web and server containers.
---

# Google Tag Manager

Use the Markifact tools for every Tag Manager task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID or a tag type.

## Pick the container

1. Run `gtm_list_accounts`, then `gtm_list_containers` for the account, and match the user's container by name or public ID (GTM-XXXXXXX). `gtm_lookup_container` finds a container from its public ID.
2. Work inside a workspace: `gtm_list_workspaces`, or create one with `gtm_create_workspace` for a separate set of changes.

## Audits

Read before changing anything:

- **Live version:** `gtm_get_live_version` shows what is published now
- **Tags, triggers and variables:** `gtm_list_tags`, `gtm_list_triggers` and `gtm_list_variables`
- **Pending changes:** `gtm_get_workspace_status` shows unpublished changes and conflicts

Look for paused or duplicate tags, tags without a firing trigger, unused triggers and variables, missing consent settings, and conversion tags that fire on the wrong events. Present findings as a short table, then propose changes.

## Changes

1. Make every change in a workspace: `gtm_create_tag`, `gtm_update_tag`, `gtm_create_trigger`, `gtm_create_variable` and their update and delete counterparts.
2. Read an existing tag of the same kind with `gtm_get_tag` and copy its type and parameter shape. No operation lists every tag type.
3. Check the workspace compiles with `gtm_quick_preview_workspace`. Compiler error details show only in the Tag Manager interface, so point the user there if it fails.
4. Create a version with `gtm_create_version`, then publish it with `gtm_publish_version` only after the user approves.

Every change runs through `run_write_operation`. Before it, tell the user the container, the workspace and what will change, and wait for their confirmation. Publishing changes the live site, so confirm separately before publishing.
