---
name: seo
description: Do SEO work through Markifact. Use for Google Search Console and Bing Webmaster reports, URL inspection, sitemaps and URL submission, keyword research, rank checks, backlinks, competitor gaps, Google Trends and page speed, with Semrush, Ahrefs or DataForSEO when the user has them connected.
---

# SEO

Use the Markifact tools for every SEO task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, field name or metric name.

## Sources

| Job | Operations |
|---|---|
| Google rankings and traffic | `gsc_select_accounts`, `gsc_get_report`, `gsc_list_report_fields` |
| Google indexing | `gsc_inspect_url`, `gsc_list_sitemaps`, `gsc_submit_sitemap` |
| Bing rankings, traffic and crawling | `bing_webmaster_select_accounts`, `bing_webmaster_get_report`, `bing_webmaster_get_crawl_stats`, `bing_webmaster_list_crawl_issues` |
| Bing indexing | `bing_webmaster_submit_urls`, `bing_webmaster_submit_sitemap`, `bing_webmaster_block_urls` |
| Keywords, competitors, backlinks | operations starting with `semrush_`, `ahrefs_` or `dataforseo_` |
| Live Google results | `google_search_serp` |
| Search interest and trending searches | `google_trends_explore`, `google_trends_trending_now` |
| Page speed | `pagespeed_insights_analyze_url` |

Semrush, Ahrefs and DataForSEO each need the user's own connection and bill the user's own plan. Use the one the user has connected; run `list_connections` when unsure, and never mix two of them in one comparison.

## Pick the site

- Run `gsc_select_accounts` (or `bing_webmaster_select_accounts`) and match the user's site. A domain property and a URL-prefix property for the same site report different numbers; say which one you used.
- Search Console data lags about two days. Resolve the date range before running, and say which range you used.

## Audits

A useful first audit covers:

- **Quick wins:** queries ranking 5 to 15 with high impressions and low click-through rate
- **Losers:** pages and queries that lost the most clicks against the previous period
- **Indexing:** key pages inspected with `gsc_inspect_url`, and sitemap errors
- **Competitors:** keywords competitors rank for and the site does not, from the user's keyword tool
- **Speed:** Core Web Vitals for the top landing pages

Present findings as a short table with the numbers, then propose fixes.

## Changes

- Sitemap and URL submissions, URL blocks and site changes in Bing run through `run_write_operation`. Before each, tell the user the site and exactly what will be submitted, blocked or removed, and wait for their confirmation.
