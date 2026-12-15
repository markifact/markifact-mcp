---
name: ad-library
description: Search public ad libraries through Markifact. Use for competitor ad research in the Meta Ad Library (Facebook and Instagram), Google Ads Transparency Center, TikTok Ad Library and LinkedIn Ad Library, and for comparing competitors' copy, creatives, offers and formats.
---

# Ad Library

Use the Markifact tools for every Ad Library task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, field name or metric name.

## Pick the library

| Library | Operation | Search by |
|---|---|---|
| Meta Ad Library (Facebook, Instagram) | `meta_ads_library` | keyword, Facebook page ID, or a Meta Ad Library link the user pastes |
| Google Ads Transparency Center | `gads_ads_transparency` | the company's domain or advertiser ID |
| TikTok Ad Library | `tiktok_ads_library` | keyword or advertiser |
| LinkedIn Ad Library | `linkedin_ads_library` | keyword or advertiser |

None of these needs an ad account connection. When the user names a competitor without saying where, start with the Meta Ad Library and Google, then offer TikTok and LinkedIn.

## Searching

- For the Meta Ad Library, the most precise search is the competitor's page. If the user has a Meta Ad Library link, pass it as is; otherwise search by keyword and confirm the right page before going further.
- Set the country the user cares about. Meta defaults to all countries.
- Each search costs credits by the number of ads returned, so ask for the number of ads you need rather than everything.

## Analysis

A useful competitor review covers:

- **Volume:** how many ads are active, and since when. Ads that have run for months are usually the ones that work.
- **Messaging:** the hooks, offers, prices and calls to action, grouped by theme
- **Formats:** image, video and carousel, and the platforms they run on
- **Changes:** new ads in the last weeks, which often signal a launch or a sale

Present findings as a short table per competitor, then the takeaways. Quote ad copy exactly, and link each ad when the result includes a link.
