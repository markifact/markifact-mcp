---
name: keyword-research
description: Do keyword research through Markifact. Use for search volume, CPC, competition, difficulty and intent, keyword ideas and questions, competitor and gap keywords, and seasonality, from Google Ads Keyword Planner, Microsoft Ads, Semrush, Ahrefs, DataForSEO and Google Trends.
---

# Keyword Research

Use the Markifact tools for every Keyword Research task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, field name or metric name.

## Sources

| Job | Operations |
|---|---|
| Google search volume, CPC and ideas | `gads_keyword_planner` (needs a Google Ads connection) |
| Bing search volume, CPC and ideas | `microsoft_ads_get_keyword_ideas`, `microsoft_ads_get_keyword_traffic_estimates` |
| Bing organic keyword data | `bing_webmaster_research_keywords` |
| Volume, difficulty, intent and ideas | operations starting with `semrush_`, `ahrefs_` or `dataforseo_`, such as `semrush_get_keyword_overview`, `ahrefs_find_keyword_ideas` or `dataforseo_get_search_volume` |
| Competitor and gap keywords | `semrush_compare_domains`, `semrush_get_domain_organic_keywords`, `semrush_get_domain_paid_keywords`, `ahrefs_get_organic_keywords`, `dataforseo_get_keyword_gap`, `dataforseo_get_ranked_keywords` |
| Seasonality and rising queries | `google_trends_explore` |
| Live Google results | `google_search_serp` |
| Amazon keywords | `amazon_ads_get_keyword_recommendations` |

Semrush, Ahrefs and DataForSEO each need the user's own connection and bill the user's own plan. Use the one the user has connected; run `list_connections` when unsure.

## Rules

- Every source estimates volume its own way. Never mix two sources in one comparison, and say which source each number comes from.
- Set the country and language first; volumes change a lot by market.
- `gads_keyword_planner` discovers ideas from keywords or a website, or returns historical metrics for a list. With a monthly breakdown it takes at most 10 keywords per request, so run longer lists in batches.
- Google Trends values are relative interest from 0 to 100, not volumes.

## Workflow

1. Start from the user's seeds, their website, or a competitor's domain.
2. Expand into ideas and questions.
3. Add volume, CPC, difficulty and intent from one source.
4. Group the keywords by intent and topic.
5. Map each group to a page for SEO or an ad group for paid search.

Present the result as a table with the keyword, volume, CPC, difficulty, intent and group, sorted by opportunity, then say which groups to act on first.
