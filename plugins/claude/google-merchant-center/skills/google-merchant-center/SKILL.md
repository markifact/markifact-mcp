---
name: google-merchant-center
description: Work with Google Merchant Center through Markifact. Use for product disapprovals and account issues, product performance, price benchmarks and best sellers, competitive visibility, and changes to products, promotions, data sources, inventory and shipping.
---

# Google Merchant Center

Use the Markifact tools for every Google Merchant Center task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, field name or metric name.

## Pick the account

1. Run `gmc_select_accounts` to list the Merchant Center accounts the connection can reach, and match the user's store by name.
2. Pass the chosen account in every later call.

## Diagnostics

- Start with `gmc_list_account_issues` for account-level problems and `gmc_list_aggregate_product_statuses` for counts of approved, limited and disapproved products.
- Use `gmc_list_products` with status details, or `gmc_get_product_status` for one product, to see each issue with its fix and the countries it affects.

## Reports

- Use `gmc_get_report` for product performance. Check field names with `gmc_list_report_fields` first.
- Use `gmc_get_price_benchmarks` and `gmc_get_price_suggestions` for price competitiveness, `gmc_get_best_selling_products` and `gmc_get_best_selling_brands` for market demand, and the competitive visibility operations for how the store ranks against others.
- Resolve the date range before running, and say which range you used.

## Audits

A useful first audit covers:

- **Disapprovals:** the most common item issues and how many products each affects
- **Prices:** products priced well above the benchmark
- **Opportunities:** best sellers in the store's categories that the store does not list

Present findings as a short table with the numbers, then propose fixes.

## Changes

- Update products with `gmc_update_product_input`, add them with `gmc_insert_product_input`, and remove them with `gmc_delete_product_input`.
- Manage promotions with `gmc_insert_promotion`, data sources with `gmc_create_data_source` and `gmc_update_data_source`, and shipping with `gmc_update_shipping_settings`.
- Every change runs through `run_write_operation`. Before it, tell the user the account, the products or settings affected and what will change, and wait for their confirmation.
