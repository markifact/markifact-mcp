---
name: google-merchant-center
description: Start any Google Merchant Center task through Markifact. Use to pick the Merchant Center account and to find the right Google Merchant Center skill for disapprovals, products, promotions and shipping, reports or a full audit.
---

# Google Merchant Center

Use the Markifact tools for every Google Merchant Center task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, field name or metric name.

## Pick the account

1. Run `gmc_select_accounts` to list the Merchant Center accounts the connection can reach, and match the user's store by name.
2. Pass the chosen account in every later call.

## Which skill to use

| Task | Skill |
|---|---|
| Disapproved or limited products, account issues | `google-merchant-center-disapprovals` |
| Add, update or remove products, inventory, data sources | `google-merchant-center-products` |
| Promotions, shipping, return policies, regions | `google-merchant-center-promotions-shipping` |
| Product performance, prices, best sellers, competitors | `google-merchant-center-reports` |
| A full account review | `google-merchant-center-audit` |

## Changes

Every change runs through `run_write_operation`. Before it, tell the user the account, the products or settings affected and what will change, and wait for their confirmation.
