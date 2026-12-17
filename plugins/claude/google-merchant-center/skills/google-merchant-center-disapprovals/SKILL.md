---
name: google-merchant-center-disapprovals
description: Find and fix Google Merchant Center disapprovals through Markifact. Use for disapproved or limited products, item issues, account-level problems and the countries each Google Merchant Center issue affects.
---

# Google Merchant Center disapprovals

Pick the account first with the `google-merchant-center` skill.

## Find the problems

1. Run `gmc_list_account_issues` for account-level problems, such as policy or website issues that affect every product.
2. Run `gmc_list_aggregate_product_statuses` for counts of approved, limited and disapproved products by destination and country.
3. Run `gmc_list_products` with status details to list the affected products, or `gmc_get_product_status` for one product. Each issue comes with its severity, the fix Google suggests and the countries it affects.

## Report them

- Group products by issue, most affected first, with the number of products for each.
- Separate issues that stop products from showing from those that only limit them.
- For each issue, give the fix in plain words: which attribute to change and to what.

## Fix them

- Fix product data with `gmc_update_product_input`; the `google-merchant-center-products` skill covers it.
- Changes reach Merchant Center after Google processes them, so tell the user that statuses update later, not at once.
