---
name: google-merchant-center-products
description: Add, update and remove Google Merchant Center products through Markifact. Use for product data such as titles, prices, availability and identifiers, regional and local inventory, and Google Merchant Center data sources and file uploads.
---

# Google Merchant Center products

Pick the account first with the `google-merchant-center` skill.

## Read products

- `gmc_list_products` lists products with their attributes; `gmc_get_product` reads one.
- `gmc_list_data_sources` and `gmc_get_data_source` show where products come from, and `gmc_get_latest_file_upload_status` shows the last file upload and its errors.

## Change products

- Add products with `gmc_insert_product_input`, update them with `gmc_update_product_input` and remove them with `gmc_delete_product_input`.
- These work on API data sources. A product that comes from a file or another feed is changed in that feed, or through a supplemental API data source; check `gmc_list_data_sources` first.

## Inventory

- Regional inventory: `gmc_list_regions`, `gmc_create_region`, `gmc_list_regional_inventories`, `gmc_insert_regional_inventory` and `gmc_delete_regional_inventory`.
- Local inventory for physical stores: `gmc_list_local_inventories`, `gmc_insert_local_inventory` and `gmc_delete_local_inventory`.

## Data sources

- Create and update data sources with `gmc_create_data_source` and `gmc_update_data_source`, start a fetch with `gmc_fetch_data_source`, and remove one with `gmc_delete_data_source`.

Every change runs through `run_write_operation` after the user confirms it.
