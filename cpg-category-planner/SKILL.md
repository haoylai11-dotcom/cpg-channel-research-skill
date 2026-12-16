---
name: cpg-category-planner
description: Research and propose the channel strategy for a new CPG category before full prospect research begins. Use it to identify both reusable channel types and category-unique channels, along with sources, packaging fit, opportunity signals, boundaries, costs, and risks; produce a draft category YAML and human-readable plan for approval. Do not run full lists, write Lark, enrich contacts, or start outreach.
---

# CPG Category Planner

Design the research system before running it. This skill performs small, source-grounded channel reconnaissance and produces a plan for human approval; it does not build the full company list.

Read [references/planning-method.md](references/planning-method.md) before research and use [references/plan-output.md](references/plan-output.md) for deliverables.

## Inputs

Require or infer:

- category name and target geography;
- target customer/product definition;
- packaging capabilities or desired package types;
- important exclusions or regulatory concerns;
- available destinations and paid-tool constraints.

If the user supplies only a category name, research enough to propose these items and mark material choices for review rather than blocking immediately.

## Workflow

1. Define the category's physical consumer products and obvious non-targets.
2. Map the category ecosystem: marketplaces, brand/retailer directories, co-manufacturers, shared production/incubators, ingredient/import/distribution partners, packaging designers, trade shows, awards/accelerators, regional signals, media, and social seed accounts.
3. Run the mandatory Special Channel Scan in the planning method. Look for category-native discovery paths that the reusable channel list misses; do not force every category into the coffee-shaped 03–11 structure.
4. Verify that each proposed source currently exists and can reveal brands or referrers. Record the source URL and access limitations.
5. Run only a small reconnaissance sample sufficient to estimate relevance, novelty, and duplication. Do not continue into full-list collection.
6. Propose qualifying packaging and observable Packaging Opportunity signals.
7. Give every proposed channel a finite boundary or measurable saturation rule, likely yield, refresh cadence, cost/access risk, and keep/omit recommendation.
8. Propose a run order prioritizing direct, high-yield and category-unique brand sources before partner/referral expansion unless evidence supports another order.
9. Produce a human-readable plan and a machine-readable YAML with `approval.status: draft`.
10. Stop and ask for plan approval. Do not invoke the execution skill or mark the plan approved yourself.

## Boundaries

- Every factual source claim needs a link; otherwise use `unknown`.
- No full-channel scraping, Lark writes, paid APIs, personal contact lookup, CRM creation, or outreach.
- A user request to “plan” does not authorize execution.
- The planner may recommend omitting a coffee-style channel that has no meaningful category equivalent.

