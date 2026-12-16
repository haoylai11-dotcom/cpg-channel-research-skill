# Plan output contract

Create these files under `category-plans/<category-slug>/`:

```text
channel-plan.md
category.draft.yaml
source-reconnaissance.csv
```

## `channel-plan.md`

Include:

1. category and target definition;
2. packaging-fit definition;
3. Packaging Opportunity signals;
4. source landscape with evidence links;
5. recommended channels, boundaries, completion rules, run order, and refresh cadence;
6. a dedicated `特殊渠道扫描` section containing checked lenses, queries, special-channel candidates, uniqueness evidence, and include/omit decisions;
7. omitted channels and reasons;
8. estimated yield, overlap, access/cost risk, and human decisions;
9. explicit approval checklist.

## `category.draft.yaml`

Follow the executor's category schema and begin with:

```yaml
schema_version: 1
approval:
  status: draft
  approved_by: ""
  approved_at: ""
```

Do not set `status: approved`. The execution runner rejects drafts.

Every category-specific channel included in `channels` must carry:

```yaml
channel_origin: category_specific
why_unique: "Why generic channels do not cover this population"
```

Also add a top-level audit list:

```yaml
special_channel_review:
  conclusion: "found | none_found"
  lenses_checked: []
  omitted_candidates: []
```

## Approval handoff

Ask the human to review the plan and YAML. After the human approves, they may change the approval block to:

```yaml
approval:
  status: approved
  approved_by: "name or team"
  approved_at: "YYYY-MM-DD"
```

Only then may `$cpg-channel-research` run the formal channels.

