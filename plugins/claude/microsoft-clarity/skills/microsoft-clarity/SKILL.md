---
name: microsoft-clarity
description: Work in Microsoft Clarity through Markifact. Use for Clarity dashboard data, rage and dead clicks, scroll depth, JavaScript errors, Core Web Vitals, finding session recordings, and AI visibility reports on AI citations, AI crawlers and topic insights.
---

# Microsoft Clarity

Use the Markifact tools for every Microsoft Clarity task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, field name or metric name.

Each Clarity connection covers one project. If the user has several, ask which site they mean and use that project's connection.

## Reports

| Task | Operation |
|---|---|
| Dashboard metrics for the last 1 to 3 days, by up to 3 dimensions | `microsoft_clarity_export_dashboard_data` |
| Any other date range, one question at a time | `microsoft_clarity_query_analytics_dashboard` |
| Session recordings to watch | `microsoft_clarity_list_session_recordings` |
| How AI assistants cite the site | `microsoft_clarity_get_ai_citations_report` |
| AI crawler and bot traffic | `microsoft_clarity_get_bot_activity_report` |
| Topic insights and their reports | `microsoft_clarity_list_topic_insights`, then `microsoft_clarity_get_topic_insight_report` |

- Clarity allows only 10 dashboard exports per project per day. Plan the dimensions before calling `microsoft_clarity_export_dashboard_data`, and use `microsoft_clarity_query_analytics_dashboard` for anything older than 3 days.
- `microsoft_clarity_query_analytics_dashboard` takes one plain-language question. Ask for one metric per question and always state the date range.
- Recordings play only in Clarity. Return the links with each session's duration, pages and clicks; up to 250 sessions per run.
- AI citations and topic insights need a verified AI Visibility domain in the Clarity project. Bot activity needs a CDN connected under Bot Activity; check with the `cdn_providers` report type before reading an empty report as no bot traffic.
- Clarity ignores values it does not know instead of returning an error, so use only the values listed in each operation's inputs.

## Site review

A useful first review covers:

- **Frustration:** pages with the most rage clicks, dead clicks and quick backs
- **Engagement:** scroll depth and engagement time on the top landing pages, by device
- **Errors:** JavaScript errors by page, with a few recordings to watch
- **AI visibility:** AI citations and AI crawler visits, when set up

Present findings as a short table with the numbers, then suggest what to fix first.
