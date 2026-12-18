---
name: bing-webmaster
description: Work in Bing Webmaster Tools through Markifact. Use for Bing search performance by query, page or day, crawl stats, Bing keyword research, URL and sitemap submission, blocking or unblocking URLs in Bing, and adding or verifying sites.
---

# Bing Webmaster Tools

Use the Markifact tools for every Bing Webmaster Tools task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, field name or metric name.

Start with `bing_webmaster_select_accounts` and match the user's site; say which site you used.

## Reports

| Task | Operations |
|---|---|
| Clicks, impressions, CTR and position by query, page or day | `bing_webmaster_get_report` |
| Pages crawled, pages in index, crawl errors and status codes by day | `bing_webmaster_get_crawl_stats` |
| Metric and dimension names for both | `bing_webmaster_list_report_fields` |
| Bing impressions for keywords, and related keywords | `bing_webmaster_research_keywords` |
| Submitted sitemaps and their status | `bing_webmaster_list_sitemaps` |
| URLs currently blocked from Bing results | `bing_webmaster_list_blocked_urls` |

- Bing keeps only recent months of data, so older date ranges come back empty.
- Query and page stats arrive in weekly buckets, so totals near the edges of a date range can differ a little from the Bing interface.
- Query and page cannot be combined in one report unless one of them is fixed with an EQUALS filter.
- Crawl metrics other than pages crawled are daily snapshots (for example pages in index that day), so compare them day to day rather than adding them up.
- Keyword research covers Bing search as a whole, not only the user's site.

## Changes

- `bing_webmaster_submit_urls` submits one URL or many, checks the site's daily quota first and reports what is left.
- `bing_webmaster_submit_sitemap` and `bing_webmaster_remove_sitemap` manage sitemap and feed submissions. Removing one never deletes the file on the site.
- `bing_webmaster_block_urls` hides URLs or directories from Bing results, either fully or only the cached copy, for 90 days. `bing_webmaster_unblock_urls` needs the same entity type and block type that were used; check them with `bing_webmaster_list_blocked_urls`.
- `bing_webmaster_add_site`, `bing_webmaster_verify_site` and `bing_webmaster_remove_site` manage sites. A new site must publish Bing's verification tag, file or DNS record before verification succeeds; a failed verification is a normal result. Removing a site deletes its history in Bing Webmaster Tools, not its pages from Bing.

Every change runs through `run_write_operation`. Before each one, tell the user the site and exactly what will be submitted, blocked, removed or added, and wait for their confirmation.

## Site review

A useful first review covers:

- **Traffic:** clicks and impressions by week, and the queries and pages that gained or lost the most
- **Opportunities:** queries with many impressions, a position between 5 and 20 and a low CTR
- **Crawling:** pages crawled, pages in index and crawl errors over the last weeks
- **Sitemaps:** each sitemap's status and URL count

Present findings as a short table with the numbers, then suggest the next steps.
