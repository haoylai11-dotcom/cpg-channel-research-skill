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
6. omitted channels and reasons;
7. estimated yield, overlap, access/cost risk, and human decisions;
8. explicit approval checklist.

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

## Approval handoff

Ask the human to review the plan and YAML. After the human approves, they may change the approval block to:

```yaml
approval:
  status: approved
  approved_by: "name or team"
  approved_at: "YYYY-MM-DD"
```

Only then may `$cpg-channel-research` run the formal channels.

