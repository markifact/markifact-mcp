---
name: adjust
description: Report on Adjust mobile measurement data through Markifact. Use for installs, cost, eCPI, revenue, ROAS, cohort and retention reports, SKAdNetwork and fraud reports, by app, network, campaign, creative, country or platform.
---

# Adjust

Use the Markifact tools for every Adjust task. Follow the find, inspect, run flow from the `getting-started` skill: find the operation with `find_operations`, read its inputs with `get_operation_inputs`, then run it. Never guess an operation ID, field name or metric name.

This plugin reads Adjust reports. It cannot change apps, trackers or settings.

## Reports

- Start with `adjust_select_accounts` and match the user's app.
- `adjust_get_report` covers performance, installs, revenue, cohort, SKAdNetwork and fraud reports.
- Check metric and dimension names with `adjust_list_report_fields` first; never guess them. Adjust has hundreds of metrics, so search the field list with a filter.
- Network-reported numbers (network installs, network cost) and Adjust-attributed numbers differ; say which ones a table uses.
- Cohort metrics count events by install date, not by the day they happened.

A useful first review covers:

- **Acquisition:** installs, cost and eCPI by network and campaign
- **Return:** revenue and ROAS by network, with cohort ROAS where available
- **Quality:** rejected installs by network and reason
- **Trend:** installs and cost by week, organic against paid

Present findings as a short table with the numbers, then suggest where to move budget.
