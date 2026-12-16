---
name: coffee-channel-research
description: Run or audit evidence-based coffee prospect and referral-channel research, including packaging-fit grading, packaging-opportunity analysis, optional Lark staging, completion checks, and adaptation to another CPG category. Do not use it to spend enrichment credits, collect personal contact data, create CRM contacts, or send outreach without separate authorization.
---

# Coffee Channel Research

Build a source-grounded coffee brand and referral-partner pool. A formal run ends at a reproducible research boundary, not at an arbitrary number of names.

Before research or grading, read [references/research-policy.md](references/research-policy.md). Its evidence, routing, grading, legal-risk, human-review, and authorization rules control this skill.

## Choose the mode

- For one channel, read only its section in [references/channels.md](references/channels.md).
- For a formal multi-channel run, completion audit, or “run all channels” request, read [references/full-run.md](references/full-run.md) and all of [references/channels.md](references/channels.md). Continue across channels without asking for channel-by-channel confirmation.
- Before changing Lark tables, fields, views, or promotion logic, read [references/lark-workflow.md](references/lark-workflow.md).
- When adapting the method to tea or another CPG category, read [references/category-porting.md](references/category-porting.md).

## Research workflow

1. Read the category overview, target-channel records, and existing run summary when available. Preserve the declared boundary and human edits.
2. Cache the target table/file and cross-channel dedupe keys before enrichment. Prefer normalized official domain; when absent, use normalized entity name and mark the key as weak.
3. Discover entities inside the declared source boundary. Record the discovery URL and only the smallest verifiable claim. Directory presence is not a growth signal.
4. Resolve the entity and official site. A cafe is a brand prospect only when it sells its own packaged retail product; serving drinks or reselling another roaster is insufficient.
5. Route each entity according to the research policy: brand prospect, channel partner, peer supplier, legal-risk exclusion, or exact human-review question.
6. Run the Packaging Opportunity pass on every brand. Check plain bag plus label, printed-bag price pressure, new or seasonal SKU, low-MOQ launch, expansion/new store, award/certification, and package-size change. Cite a page or write `unknown`.
7. Keep discovery, enrichment/grading, and approved contact work in one channel table or dataset, using fields/views rather than separate tables per stage.
8. Stop at the human-review gate. Separate explicit authorization is required before paid enrichment, personal contact lookup, CRM contact creation, or outreach.
9. Update the run summary with sources planned/completed, entities scanned, unique entities, brand prospects, partners, exclusions/C, unresolved rows, human-review pending, newest-batch yield, costs/credits, and completion reason.

## Completion standard

Twenty rows is a pilot batch, never formal completion. Mark a channel `本轮完成` only when:

- its declared source/search boundary is exhausted or its declared saturation rule is met;
- every discovered entity has a resolved status;
- cross-channel dedupe is complete;
- brand rows have official-site/product evidence or a precise unresolved reason;
- every human-review row states the exact question; and
- the summary can be reproduced from the recorded sources and counts.

Use `定期更新` for sources that change over time. Do not imply permanent completion.

## Output discipline

- Write `unknown` when a fact lacks a linkable source; do not fill gaps from intuition.
- Distinguish discovery, product, packaging, and recent-signal evidence.
- Do all local matching, dedupe, validation, and dry-run work before any batch write.
- Never overwrite human fields or already-sent workflow state.
- Report API calls, paid credits, counts, limitations, and remaining human decisions.

## One-command runner

The installed skill includes `scripts/run_all_channels.sh`. It starts a complete 03–11 run in the chosen workspace. Live Lark writes are opt-in with `--write-lark`; paid enrichment, personal contact lookup, CRM contact creation, and outreach remain outside the run.

