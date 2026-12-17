---
name: google-merchant-center-reports
description: Report on Google Merchant Center performance through Markifact. Use for product clicks and impressions, price benchmarks and price suggestions, best-selling products and brands, and Google Merchant Center competitive visibility against other stores.
---

# Google Merchant Center reports

Pick the account first with the `google-merchant-center` skill.

## Product performance

- Use `gmc_get_report` for clicks, impressions and click-through rate by product, brand, category or day. Check field names with `gmc_list_report_fields` first.
- Use `gmc_get_non_product_performance_report` for clicks and impressions on the store's own pages that are not products.
- Resolve the date range before running, and say which range you used.

## Prices

- `gmc_get_price_benchmarks` compares each product's price with what other stores charge.
- `gmc_get_price_suggestions` gives Google's suggested prices and the expected effect on clicks and conversions.

## Market demand

- `gmc_get_best_selling_products` and `gmc_get_best_selling_brands` show what sells in the store's categories and countries, and whether the store carries it.

## Competitors

- `gmc_get_competitive_visibility_competitors`, `gmc_get_competitive_visibility_top_merchants` and `gmc_get_competitive_visibility_benchmark` show which stores compete for the same shoppers and how the store's visibility compares.

Present results as a short table with the numbers, then the one or two points that matter.
