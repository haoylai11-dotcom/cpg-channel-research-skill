# Plan output contract

Create these files under `category-plans/<category-slug>/`:

```text
channel-plan.md
category.draft.yaml
source-reconnaissance.csv
```

## `channel-plan.md`

Include:

1. verified Dylign capability snapshot, source links, and verification date;
2. category packaging landscape and capability-fit matrix;
3. primary TA, secondary TA, channel partners, and non-target definition;
4. packaging-fit definition;
5. Packaging Opportunity signals;
6. source landscape with evidence links;
7. recommended channels, boundaries, completion rules, run order, and refresh cadence;
8. a dedicated `特殊渠道扫描` section containing checked lenses, queries, special-channel candidates, uniqueness evidence, and include/omit decisions;
9. omitted channels and reasons;
10. estimated yield, overlap, access/cost risk, and human decisions;
11. explicit approval checklist.

## `category.draft.yaml`

Follow the executor's category schema and begin with:

```yaml
schema_version: 1
approval:
  status: draft
  approved_by: ""
  approved_at: ""
```

Also include a sourced capability and TA contract:

```yaml
dylign_capability_snapshot:
  verified_at: "YYYY-MM-DD"
  sources: []
  packaging_formats: []
target_account_profile:
  primary: []
  secondary: []
  channel_partners: []
  non_targets: []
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

