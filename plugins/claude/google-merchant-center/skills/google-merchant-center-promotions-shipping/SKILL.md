---
name: google-merchant-center-promotions-shipping
description: Manage Google Merchant Center promotions, shipping and returns through Markifact. Use for promotion setup and checks, shipping rates and delivery times, return policies and regions in Google Merchant Center.
---

# Google Merchant Center promotions, shipping and returns

Pick the account first with the `google-merchant-center` skill.

## Promotions

- `gmc_list_promotions` and `gmc_get_promotion` show promotions and their status.
- Create one with `gmc_insert_promotion`. Check the dates, the products it applies to and the offer before asking the user to confirm.

## Shipping

- Read the current settings with `gmc_get_shipping_settings`.
- Change them with `gmc_update_shipping_settings`: rates, free shipping thresholds, delivery countries and delivery times. Start from the current settings and change only what the user asked.
- Regions used in shipping come from `gmc_list_regions` and `gmc_create_region`.

## Returns

- `gmc_list_return_policies` shows the return policies per country.
- Add one with `gmc_create_return_policy` and remove one with `gmc_delete_return_policy`.

Every change runs through `run_write_operation` after the user confirms it.
