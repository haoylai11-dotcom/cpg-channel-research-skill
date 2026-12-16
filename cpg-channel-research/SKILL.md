---
name: cpg-channel-research
description: Build or audit evidence-based, multi-channel prospect and referral research for a configurable CPG category, including category-specific source design, packaging-fit grading, packaging-opportunity analysis, cross-channel dedupe, optional Lark staging, completion checks, and reusable category presets. Do not spend enrichment credits, collect personal contact data, create CRM contacts, or send outreach without separate authorization.
---

# CPG Channel Research

Build a source-grounded brand and referral-partner pool for the category selected by the user or a category YAML file. A formal run ends at a reproducible source boundary or measured saturation point, not an arbitrary row count.

Before discovery or grading, read [references/research-policy.md](references/research-policy.md). Its evidence, routing, grading, legal-risk, human-review, and authorization rules control every category.

## Select the category

- Use an existing preset from `categories/` when it matches the requested category.
- If a user supplies another YAML file, treat that file as the category contract.
- If no preset exists, use `$cpg-category-planner` to research the channel landscape and create a draft plan. Do not begin the formal run until the configuration records `approval.status: approved` with an approver and date.
- Do not silently reuse coffee sources, targets, or packaging assumptions for another category.

## Choose the mode

- For a full-category run or completion audit, read [references/full-run.md](references/full-run.md), [references/channel-framework.md](references/channel-framework.md), and the selected category configuration.
- For one channel, read its entry in the selected configuration plus the matching channel type in [references/channel-framework.md](references/channel-framework.md).
- Before changing Lark tables, fields, views, or promotion logic, read [references/lark-workflow.md](references/lark-workflow.md).

## Shared workflow

1. Load and validate the category contract: target products, non-targets, qualifying packaging, channel definitions, declared sources/search sets, completion rules, and packaging-opportunity signals.
   Require a completed `special_channel_review`; approved category-specific channel IDs are first-class channels and must not be dropped merely because they are outside the reusable numbering scheme.
2. Read existing category overview, channel records, and run summary when available. Preserve declared boundaries and human edits.
3. Cache existing records and cross-channel dedupe keys. Prefer normalized official domain; use normalized entity name only as a marked weak fallback.
4. Discover entities inside each declared channel boundary. Record the discovery URL and only the smallest verifiable claim. Directory inclusion and social relationships are not growth or commercial-relationship proof.
5. Resolve official identity, product evidence, business type, and packaging evidence. Route every entity using the research policy.
6. Run the category-defined Packaging Opportunity pass on every brand. Cite a page for each asserted signal or write `unknown`.
7. Continue across channels without asking for per-channel or per-batch approval. Pause only at the authorization and access boundaries in the full-run reference.
8. Stop at human review. Separate explicit authorization is required before paid enrichment, personal contact lookup, CRM contact creation, or outreach.
9. Produce per-channel output, cross-channel dedupe, and a reproducible run summary with sources, yields, costs, limitations, and completion reasons.

## Completion standard

Twenty rows is a pilot, never a formal completion rule. A channel is complete only when its configured source boundary is exhausted or its configured saturation rule is met, every entity is resolved or has an exact human question, dedupe is complete, and the recorded counts can reproduce the conclusion.

Use `定期更新` for changing sources. Never imply permanent completeness.

## One-command runner

Run `scripts/run_category.sh --config <category.yaml> [workspace]`. The runner rejects draft/unapproved configurations. Live Lark writes require `--write-lark`. The runner does not authorize paid enrichment, personal contact lookup, CRM contact creation, or outreach.

