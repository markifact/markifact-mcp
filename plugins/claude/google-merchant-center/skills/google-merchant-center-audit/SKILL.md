---
name: google-merchant-center-audit
description: Run a Google Merchant Center audit through Markifact. Use to review a whole Google Merchant Center account at once, covering disapprovals, product data quality, prices against benchmarks, missed best sellers and shipping and returns setup.
---

# Google Merchant Center audit

Pick the account first with the `google-merchant-center` skill.

## What to check

1. **Account issues:** `gmc_list_account_issues`. Anything here can affect every product, so it comes first.
2. **Disapprovals:** `gmc_list_aggregate_product_statuses`, then `gmc_list_products` with status details for the most common item issues and how many products each affects.
3. **Product data:** titles, prices, availability and identifiers that are missing or inconsistent, from `gmc_list_products`.
4. **Prices:** `gmc_get_price_benchmarks` for products priced well above other stores.
5. **Opportunities:** `gmc_get_best_selling_products` for best sellers in the store's categories that the store does not list.
6. **Shipping and returns:** `gmc_get_shipping_settings` and `gmc_list_return_policies` for countries without shipping or return terms.
7. **Performance:** `gmc_get_report` for products with impressions but few clicks.

## Report

- Start with a short summary: the three findings that matter most, with numbers.
- Then one section per check, each with a small table.
- End with a fix list ordered by how many products each fix helps. Offer to make the changes; each one needs the user's confirmation through `run_write_operation`.
