---
name: google-search-console
description: Work with Google Search Console through Markifact. Use for search performance reports (queries, pages, clicks, impressions, CTR and position), AI search results, URL indexing checks, and sitemap management.
---

# Google Search Console

Use the Markifact tools for every Search Console task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, dimension name or metric name.

## Pick the site

1. Run `gsc_select_accounts` to list the sites the connection can reach, and match the user's site by substring.
2. Pass the chosen site in every later call. Domain properties and URL-prefix properties are different sites.

## Reports

- Use `gsc_get_report` for clicks, impressions, CTR and average position by query, page, country, device or date. Check field names with `gsc_list_report_fields` first.
- Resolve the date range before running, and say which range you used. The newest two days are usually incomplete.
- Search type (web, image, video, news, Discover) is set in the report options.
- Results from AI Overviews and AI Mode come from the report's generative AI scope. That data starts on 18 May 2026 and has no query breakdown and no average position. To compare it with all results, run the report once per scope; do not subtract one from the other.

## Audits

A useful first audit covers:

- **Opportunities:** queries with many impressions, a position between 5 and 15 and a low CTR
- **Declines:** pages and queries that lost clicks compared with the previous period
- **Indexing:** important pages checked with `gsc_inspect_url` for coverage, canonical and last crawl
- **Sitemaps:** submitted sitemaps from `gsc_list_sitemaps`, with their errors and warnings

Present findings as a short table with the numbers, then propose next steps.

## Changes

- Submit or remove a sitemap with `gsc_submit_sitemap` or `gsc_delete_sitemap`.
- Every change runs through `run_write_operation`. Before it, tell the user the site and the sitemap address, and wait for their confirmation.
