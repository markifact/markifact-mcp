---
name: google-ads-audit
description: Run a full Google Ads audit through Markifact. Use when the user asks to audit a Google Ads account. Scores 52 Google Ads audit checks as Pass, Evaluate or Fail across account settings, conversion tracking, keywords, bidding, targeting, budgets, ads and assets, without changing anything.
---

# Google Ads audit

Run a full Google Ads audit on one account. The audit is read-only: change nothing while it runs.

## Setup

1. Call `gads_select_accounts` with `selection_mode: "all"` to list the user's Google Ads accounts. If there is more than one, ask the user which account to audit. Use that one account for every call below.
2. Run every query with `gads_run_gaql_query`. Call `get_operation_inputs` once first and pass only fields from its schema.
3. Use the last 30 days for anything with spend or performance: add `segments.date DURING LAST_30_DAYS` to those queries. Settings queries don't need a date.
4. Cost fields come back in micros. Divide by 1,000,000 before showing any amount.
5. If Google rejects a field or enum value, look up the current name with `gads_search_gaql_resources`, fix the query and run it again. Don't skip the check.
6. Unless a check says otherwise, only look at enabled campaigns, enabled ad groups and enabled ads or keywords.

## Scoring

Give every check exactly one score:

- **Pass**: meets best practice
- **Evaluate**: partly right, needs a human look
- **Fail**: broken or missing

Each description is one or two short sentences: what you found (with real numbers and up to 3 example campaign or ad group names) and what to do about it.

---

## 1. Account settings

```
SELECT customer.auto_tagging_enabled,
  customer.call_reporting_setting.call_reporting_enabled,
  customer.conversion_tracking_setting.effective_enablement_setting,
  customer.conversion_tracking_setting.accepted_customer_data_terms,
  customer.conversion_tracking_setting.conversion_tracking_status,
  customer.customer_agreement_setting.accepted_lead_form_terms
FROM customer
```

Treat any empty value as not enabled or not accepted.

- **Auto-Tagging**: Pass if enabled, otherwise Fail.
- **Call Reporting**: Pass if enabled, otherwise Fail.
- **Enhanced Conversions for Leads**: Google now manages enhanced conversions for leads and web in one account setting. Pass if `effective_enablement_setting` is `ON`, otherwise Fail.
- **Customer Data Terms Accepted**: Pass if accepted, otherwise Fail.
- **Lead Form Terms Accepted**: Pass if accepted, otherwise Fail.

## 2. Labels

Run three queries: `SELECT customer_label.label FROM customer_label`, `SELECT campaign_label.label FROM campaign_label`, `SELECT ad_group_label.label FROM ad_group_label`.

- **Account Labels**, **Campaign Labels**, **Ad Group Labels**: Pass if at least one exists at that level, otherwise Fail.

## 3. Auto-apply recommendations

```
SELECT recommendation_subscription.type, recommendation_subscription.status
FROM recommendation_subscription
```

- **Auto-Apply Recommendations**: Pass if no subscription is `ENABLED` (ignore `UNKNOWN` types). Otherwise Fail, and list the recommendation types being auto-applied.

## 4. Campaign types

```
SELECT campaign.name, campaign.advertising_channel_type, metrics.cost_micros
FROM campaign
WHERE campaign.status = 'ENABLED' AND segments.date DURING LAST_30_DAYS
```

Map channel types: `SEARCH` search, `PERFORMANCE_MAX` pmax, `DEMAND_GEN` demand_gen, `DISPLAY` display, `SHOPPING` shopping, `VIDEO` video, `MULTI_CHANNEL` app. Sum spend by type.

- **Campaign Types in Use**: the recommended types are search, pmax, demand_gen, display and shopping. Pass if all five have spend. Otherwise Evaluate, list the adopted and missing types, and say clearly if Search itself is missing.

## 5. Account exclusion lists

```
SELECT customer_negative_criterion.type, customer_negative_criterion.id
FROM customer_negative_criterion
```

- **Shared Negative Keyword Lists**: Pass if any `NEGATIVE_KEYWORD_LIST` exists, otherwise Fail.
- **IP Exclusions Lists**: Pass if any `IP_BLOCK` exists, otherwise Fail.
- **Placement Exclusions Lists**: Pass if any `PLACEMENT` exists, otherwise Fail.
- **Mobile App Exclusions List**: Pass if any `MOBILE_APPLICATION` exists, otherwise Fail.

## 6. Conversion tracking

```
SELECT conversion_action.id, conversion_action.name, conversion_action.primary_for_goal,
  conversion_action.attribution_model_settings.attribution_model,
  conversion_action.attribution_model_settings.data_driven_model_status
FROM conversion_action
WHERE conversion_action.status = 'ENABLED'
```

Use `conversion_tracking_status` from section 1.

- **Conversion Tracking Status**: Fail if missing, `UNKNOWN` or `NOT_CONVERSION_TRACKED`. Pass if managed by this account or a manager account, and say which.
- **Active Conversion Actions**: Pass if at least one is enabled, otherwise Fail. Include the count.
- **Primary Conversion Actions**: Fail if 0, Pass if 1 or 2, Evaluate if more than 2 (too many primary goals dilute bidding).
- **Attribution Models**: Fail if there are no enabled conversion actions. Evaluate if any action has data-driven `AVAILABLE` but uses another model, and list them. Otherwise Pass, with the share using Data-driven.

## 7. Keyword health

Keywords:

```
SELECT campaign.name, ad_group.id, ad_group.name, ad_group_criterion.keyword.text,
  ad_group_criterion.system_serving_status, ad_group_criterion.approval_status
FROM ad_group_criterion
WHERE ad_group_criterion.type = 'KEYWORD' AND ad_group_criterion.negative = FALSE
  AND ad_group_criterion.status = 'ENABLED' AND ad_group.status = 'ENABLED'
  AND campaign.status = 'ENABLED' AND campaign.advertising_channel_type = 'SEARCH'
```

Ad groups (reused in section 15):

```
SELECT campaign.name, campaign.advertising_channel_type, ad_group.id, ad_group.name
FROM ad_group
WHERE ad_group.status = 'ENABLED' AND campaign.status = 'ENABLED'
```

- **Disapproved Keywords**: Fail if any keyword is `DISAPPROVED`, otherwise Pass.
- **Low Activity Keywords**: Fail if any keyword is `RARELY_SERVED`, otherwise Pass.
- **Case Sensitive Keywords**: Fail if any keyword text has uppercase letters, otherwise Pass.
- **Ad Groups with No Keywords**: Fail if any enabled ad group in a Search campaign has no enabled keywords, otherwise Pass.

## 8. Match types and search terms

```
SELECT ad_group_criterion.keyword.match_type, metrics.cost_micros
FROM keyword_view
WHERE segments.date DURING LAST_30_DAYS
```

```
SELECT search_term_view.status, metrics.cost_micros
FROM search_term_view
WHERE segments.date DURING LAST_30_DAYS
```

- **Keyword Match Types**: sum spend by match type. Pass if both Exact and Phrase have spend. Fail if only Broad, only Exact, or Exact or Phrase is missing. Mention Broad as a plus when it runs alongside Exact and Phrase, or as an optional test when absent. Include spend by match type.
- **Search Term Coverage**: share of search term spend with status `ADDED` (out of `ADDED` plus `NONE`). Pass at 70% or more, Evaluate from 50% to 70%, Fail below 50%. Include both amounts.

## 9. Quality Score

```
SELECT ad_group_criterion.keyword.text, ad_group_criterion.quality_info.quality_score, metrics.cost_micros
FROM keyword_view
WHERE segments.date DURING LAST_30_DAYS AND metrics.cost_micros > 0
```

- **Keyword Quality Score**: ignore keywords with no score. Work out the average score, then the share of keywords below it. Fail if more than 50% are below average, Evaluate if more than 30%, otherwise Pass. Include the average and counts.

## 10. Campaign negatives

```
SELECT campaign.id, campaign.name FROM campaign
WHERE campaign.status = 'ENABLED'
  AND campaign.advertising_channel_type IN ('SEARCH', 'SHOPPING', 'PERFORMANCE_MAX')
```

```
SELECT campaign.id FROM campaign_criterion
WHERE campaign_criterion.type = 'KEYWORD' AND campaign_criterion.negative = TRUE
```

```
SELECT campaign.id, shared_set.type FROM campaign_shared_set
WHERE campaign_shared_set.status = 'ENABLED' AND shared_set.type = 'NEGATIVE_KEYWORDS'
```

- **Campaign Negative Keywords**: a campaign is covered if it has negative keywords or a linked negative keyword list. Pass if every campaign is covered, Evaluate if some are, Fail if none are. Include "X of Y campaigns" and examples of uncovered ones.

## 11. Bidding strategies

```
SELECT campaign.name, campaign.bidding_strategy_type, campaign.manual_cpc.enhanced_cpc_enabled, metrics.cost_micros
FROM campaign
WHERE segments.date DURING LAST_30_DAYS AND metrics.cost_micros > 0
```

- **Bidding Strategies**: sum spend by strategy. Start at 1.0 and subtract 0.25 for each: fewer than 3 different strategies; `MANUAL_CPC` with 10% or more of spend; any enhanced CPC in use. Pass at 1.0, Evaluate at 0.75, Fail at 0.5 or lower. Include spend by strategy.

## 12. Targeting

Locations and networks:

```
SELECT campaign.name, campaign.advertising_channel_type,
  campaign.geo_target_type_setting.positive_geo_target_type,
  campaign.network_settings.target_content_network,
  campaign.network_settings.target_partner_search_network
FROM campaign
WHERE campaign.status = 'ENABLED'
```

Languages:

```
SELECT campaign.name, campaign_criterion.language.language_constant
FROM campaign_criterion
WHERE campaign_criterion.type = 'LANGUAGE' AND campaign.status = 'ENABLED'
  AND campaign.advertising_channel_type NOT IN ('SEARCH', 'SHOPPING')
```

- **Location Settings**: Fail if any campaign uses `PRESENCE_OR_INTEREST`, with the count and examples. Otherwise Pass.
- **Search Network Settings**: Fail if any Search campaign includes the Display Network, and list them. Otherwise Pass. Mention any Search campaigns that include search partners.
- **Language Targeting**: Fail if any of these campaigns targets more than one language, otherwise Pass.

## 13. Audiences

```
SELECT user_list.name, user_list.type FROM user_list
WHERE user_list.membership_status = 'OPEN'
```

- **Rule-Based Audience** (`RULE_BASED`), **Google Analytics Audience** (`REMARKETING`), **Customer List Audience** (`CRM_BASED`), **Lookalike Audience** (`LOOKALIKE`): Pass if at least one exists, otherwise Fail. Include the count.
- **Similar Audience** (`SIMILAR`): Google retired similar audiences, so Pass if none exist and say lookalike or optimized targeting replaces them. Evaluate if old similar lists are still attached.

## 14. Budgets and scheduling

```
SELECT campaign.name, campaign.advertising_channel_type, campaign_budget.id, campaign_budget.explicitly_shared,
  metrics.search_budget_lost_impression_share, metrics.cost_micros
FROM campaign
WHERE campaign.status = 'ENABLED' AND segments.date DURING LAST_30_DAYS
```

```
SELECT campaign.id, campaign_criterion.type, campaign_criterion.device.type, campaign_criterion.bid_modifier
FROM campaign_criterion
WHERE campaign_criterion.type IN ('AD_SCHEDULE', 'DEVICE') AND campaign.status = 'ENABLED'
```

- **Budget-Limited Campaigns**: Evaluate if any Search campaign lost 10% or more impression share to budget, and list them with the share. Otherwise Pass.
- **Shared Budgets**: Evaluate if a shared budget is used by both brand and non-brand campaigns (judge by campaign names). Otherwise Pass.
- **Ad Schedule**: Pass if every Search campaign has an ad schedule. Otherwise Evaluate and list the ones running 24/7.
- **Device Bid Adjustments**: Evaluate if any device adjustment is -50% or lower, +50% or higher, or excludes a device entirely (-100%). Otherwise Pass.

## 15. Ads

Ads (reused below):

```
SELECT campaign.name, campaign.advertising_channel_type, ad_group.id, ad_group.name,
  ad_group_ad.ad.id, ad_group_ad.ad.type, ad_group_ad.ad_strength, ad_group_ad.primary_status,
  ad_group_ad.policy_summary.approval_status, ad_group_ad.policy_summary.policy_topic_entries
FROM ad_group_ad
WHERE ad_group_ad.status = 'ENABLED' AND ad_group.status = 'ENABLED' AND campaign.status = 'ENABLED'
```

Ad rotation:

```
SELECT campaign.name, campaign.ad_serving_optimization_status FROM campaign
WHERE campaign.status = 'ENABLED' AND campaign.advertising_channel_type IN ('SEARCH', 'DISPLAY')
```

- **Disapproved Ads**: Fail if any ad is `DISAPPROVED`, with examples. Otherwise Pass.
- **Ad Groups with No Ads**: using the ad groups from section 7 (skip Performance Max), Fail if any has no enabled ads. Otherwise Pass.
- **Ad Rotation**: Fail if any campaign isn't `OPTIMIZE` or `CONVERSION_OPTIMIZE`. Otherwise Pass.
- **Ad Strength**: use approved, eligible ads rated `POOR`, `AVERAGE`, `GOOD` or `EXCELLENT`. Pass if 80% or more are Good or Excellent, Evaluate from 40% to 80%, Fail below 40% or if there are no rated ads. If more than 10% are Poor, lower the score one level. Include the split.
- **Responsive Search Ad Count**: Evaluate if any Search ad group has only 1 enabled responsive search ad (no room to test), and list them. Otherwise Pass.
- **Final URL Errors**: Fail if any ad has a policy topic about a broken or unreachable destination, with examples. Otherwise Pass.

## 16. Assets

```
SELECT campaign.id, campaign.name, campaign.status, campaign.advertising_channel_type,
  campaign_asset.field_type, campaign_asset.primary_status_reasons
FROM campaign_asset
WHERE campaign.status = 'ENABLED' AND campaign_asset.status = 'ENABLED'
  AND campaign_asset.field_type IN ('SITELINK', 'CALLOUT', 'AD_IMAGE')
```

```
SELECT customer_asset.field_type FROM customer_asset
WHERE customer_asset.status = 'ENABLED' AND customer_asset.field_type IN ('SITELINK', 'CALLOUT', 'AD_IMAGE')
```

Account-level assets count for every campaign. Sitelinks apply to Search, Performance Max and Video campaigns. Callouts and images apply to Search and Performance Max.

- **All campaigns have sitelinks**: Fail if any applicable campaign has none, otherwise Pass.
- **Minimum 4 sitelinks per campaigns**: Fail if any applicable campaign has fewer than 4, otherwise Pass.
- **Disapproved Sitelinks**: Fail if any sitelink has `ASSET_DISAPPROVED`, otherwise Pass.
- **All campaigns have Callouts**: Fail if any applicable campaign has none, otherwise Pass.
- **Minimum 4 Callout per campaigns**: Fail if any applicable campaign has fewer than 4, otherwise Pass.
- **Disapproved Callouts**: Fail if any callout has `ASSET_DISAPPROVED`, otherwise Pass.
- **Image Assets**: Fail if any Search campaign has no image assets, otherwise Pass.

---

## Output

1. Build one table with 52 rows, in the order above, with these columns: **Check | Category | Score | Description**. Category is:
   - **Account Settings**: sections 1 to 4
   - **Conversion Tracking**: section 6
   - **Targeting & Bidding**: sections 5, 7 to 13, plus Ad Schedule and Device Bid Adjustments
   - **Budgets**: Budget-Limited Campaigns and Shared Budgets
   - **Ads**: sections 15 and 16
2. Create a downloadable Excel file named `Google Ads Audit - [account name].xlsx` with two tabs:
   - **Audit**: the 52-row table. Bold header row, frozen header, wrapped Description column. Color the Score cells: Pass light green (#B7DCAA), Evaluate light yellow (#FDE69C), Fail light red (#E9A39D).
   - **Summary**: account name and ID, the date range, the total Pass, Evaluate and Fail counts, and the 5 most important fixes in order of impact.
   If files can't be created in this chat, show the table in the chat instead so the user can copy it.
3. In the chat, give a short summary: total Pass, Evaluate and Fail, then the 5 most important fixes in order of impact.
4. Then list which failed checks can be fixed through Markifact, each with the exact change you would make:
   - location targeting → `gads_update_campaign_location_language`
   - campaign negative keywords → `gads_add_negative_keywords_to_campaigns` (suggest negatives from the search terms report)
   - shared negative lists → `gads_create_negative_keyword_list`, `gads_add_keywords_to_negative_list`, `gads_attach_negative_list_to_campaigns`
   - IP exclusions → `gads_manage_ip_exclusions`
   - sitelinks and callouts → `gads_create_sitelinks`, `gads_create_callouts` (draft the text from the user's landing pages)
   - ad schedule → `gads_update_campaign_ad_schedule`
   - bidding strategy → `gads_update_campaign_bidding_strategy`
   - Display Network on Search, auto-apply, primary conversions, attribution model, labels → `gads_mutate`

   Make none of these changes until the user approves each one. Each change runs through `run_write_operation`.
