---
name: apple-ads
description: Report on Apple Ads (Apple Search Ads) through Markifact. Use for campaign, ad group, ad, keyword and search term performance, spend, taps, installs, cost per tap and cost per install, by date, country, device or audience.
---

# Apple Ads

Use the Markifact tools for every Apple Ads task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, field name or metric name.

This plugin reads Apple Ads reports. It cannot create or change campaigns, keywords or bids.

## Reports

- Start with `apple_ads_select_accounts` and match the user's account.
- `apple_ads_get_report` reports at campaign, ad group, ad, keyword or search term level.
- Check metric and dimension names with `apple_ads_list_report_fields` first; never guess them.
- Installs split into tap installs (after a tap) and view installs (after an impression); total installs include both.

A useful first review covers:

- **Keywords:** spend, installs and cost per install, and keywords spending without installs
- **Search terms:** terms with installs that are not keywords yet, and irrelevant terms to add as negatives
- **Countries and devices:** where installs are cheapest
- **Trend:** spend and installs by week

Present findings as a short table with the numbers, then suggest the changes to make in Apple Ads.
