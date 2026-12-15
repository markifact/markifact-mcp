---
name: ai-search-visibility
description: Measure AI search visibility (GEO, AEO) through Markifact. Use for checking how ChatGPT, Claude, Gemini, Perplexity and Google AI Mode answer about a brand or category, AI brand mentions against competitors, Microsoft Clarity AI citations and AI crawler reports, and Search Console clicks from AI Overviews and AI Mode.
---

# AI Search Visibility

Use the Markifact tools for every AI Search Visibility task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, field name or metric name.

## Sources

| Question | Operations | Needs |
|---|---|---|
| What does Google AI Mode answer? | `google_search_ai_mode` | nothing |
| What do ChatGPT, Claude, Gemini or Perplexity answer, and who do they name? | `dataforseo_audit_llm_answer` (model API), `dataforseo_audit_assistant_answer` (the real ChatGPT or Gemini app), `dataforseo_list_llm_models` | DataForSEO |
| How often is the brand mentioned in AI answers, against competitors? | `dataforseo_get_llm_mentions_overview`, `dataforseo_get_llm_mentions`, `dataforseo_get_llm_mentions_history`, `dataforseo_get_top_mentioned` | DataForSEO with LLM Mentions |
| Which pages do AI assistants cite, and which AI crawlers visit? | `microsoft_clarity_get_ai_citations_report`, `microsoft_clarity_get_bot_activity_report` | Microsoft Clarity |
| How does the site do on tracked AI topics? | `microsoft_clarity_list_topic_insights`, `microsoft_clarity_get_topic_insight_report` | Microsoft Clarity |
| How many clicks come from AI Overviews and AI Mode? | `gsc_get_report` with the generative AI scope | Google Search Console |

Run `list_connections` to see which sources the user has, and start with what they already have.

## Answer audits

- Write the prompts a real buyer would ask, in the user's market and language, and run the same set across assistants.
- Answers change from run to run. Run important prompts more than once before drawing a conclusion, and say how many runs you made.
- Report for each prompt: whether the brand is named, its position in the answer, the competitors named, and the sources cited.

## Search Console

- The generative AI scope covers AI Overviews and AI Mode, with data from 18 May 2026. It cannot be broken down by query, and it has no average position.

## Clarity

- Citation reports need a verified AI Visibility domain in the Clarity project, and crawler reports need a CDN connected under Bot Activity. When a report comes back empty, say which of these is missing.
- Topic insight reports are created in Clarity itself. List the topics first, and open the report of a topic only when it has a completed run.

## Recommendations

End with what to change: the pages and sources AI answers cite for competitors, the questions where the brand is missing, and the pages AI crawlers fail to reach. Present the numbers first, then the actions.
