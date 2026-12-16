# CPG Channel Research Skill

A configurable Codex skill for evidence-based brand and referral-channel research across consumer packaged goods categories. Category YAML files define target products, non-targets, packaging fit, opportunity signals, channel boundaries, run order, and completion rules.

Included presets: coffee, pet food, and tea. The repository contains no API keys, CRM records, customer data, or private research output.

中文用户请先阅读：[完整中文教程](docs/zh-CN-tutorial.md)。

## Install

```bash
git clone https://github.com/haoylai11-dotcom/cpg-channel-research-skill.git
mkdir -p ~/.codex/skills
cp -R cpg-channel-research-skill/cpg-channel-research ~/.codex/skills/
cp -R cpg-channel-research-skill/cpg-category-planner ~/.codex/skills/
```

Restart Codex. Use `$cpg-category-planner` to design a new category, then `$cpg-channel-research` to execute an approved plan.

## Plan a new category before execution

```bash
./plan-category.sh --category "functional beverages" --geography "United States" ./workspace
```

This performs limited channel reconnaissance and creates:

```text
category-plans/<category>/channel-plan.md
category-plans/<category>/category.draft.yaml
category-plans/<category>/source-reconnaissance.csv
```

Review the plan, sources, boundaries, costs, packaging definition, omitted channels, and the mandatory special-channel scan. The planner must explicitly test category-native paths such as regulatory/certification databases, professional recommendation networks, vertical distributors, buying groups, specialist awards/review platforms, subscription boxes, associations, labs, and other category-specific ecosystems. If approved, update its YAML approval block:

```yaml
approval:
  status: approved
  approved_by: "your name or team"
  approved_at: "YYYY-MM-DD"
```

The execution runner rejects draft plans. After approval:

```bash
./run-category.sh --config ./workspace/category-plans/<category>/category.draft.yaml ./workspace
```

## Run a category with one command

```bash
# Coffee
./run-category.sh --config cpg-channel-research/categories/coffee.yaml ./workspace

# Pet food
./run-category.sh --config cpg-channel-research/categories/pet-food.yaml ./workspace

# Tea
./run-category.sh --config cpg-channel-research/categories/tea.yaml ./workspace
```

The runner continues across every enabled channel, researches to the configured completion boundary, deduplicates across channels, grades category-specific packaging fit, runs the Packaging Opportunity pass, and creates dated local outputs.

To opt in to a final batched Lark write:

```bash
./run-category.sh \
  --config cpg-channel-research/categories/pet-food.yaml \
  --write-lark \
  ./workspace
```

`--write-lark` authorizes only the final company/partner research-table write. It does not authorize paid enrichment, personal contact lookup, CRM contact creation, or outreach.

The legacy coffee shortcut remains available:

```bash
./run-all.sh ./workspace
```

## Add another category

```bash
cp cpg-channel-research/categories/category-template.yaml \
   cpg-channel-research/categories/snacks.yaml
```

Define target products, non-targets, qualifying packaging, observable packaging opportunities, enabled channels, run order, and each channel's boundary/completion rule. Then run it with the same command:

```bash
./run-category.sh --config cpg-channel-research/categories/snacks.yaml ./workspace
```

## Lark configuration

The skill works without external APIs. For Lark:

```bash
cp .env.example .env
```

Fill in your own app credentials, Base token, category overview/CRM table IDs, and channel-table mapping. Never commit `.env`. Lark international uses `https://open.larksuite.com`.

The public release supplies the agent workflow and batching contract. A live destination still needs a compatible schema/table mapping; it is not a credential-free universal Lark importer.

## Safety boundaries

- Every factual judgment requires a linkable source; otherwise use `unknown`.
- Human review is required before contact enrichment or CRM promotion.
- Apollo, Apify, paid services, personal contact data, CRM contacts, and outreach require separate authorization.
- The skill does not send email automatically.

## Contents

- `cpg-channel-research/SKILL.md` — generic skill entry point
- `cpg-category-planner/SKILL.md` — pre-research channel planning and approval gate
- `cpg-channel-research/categories/` — category contracts
- `cpg-channel-research/references/channel-framework.md` — reusable channel types
- `cpg-channel-research/references/research-policy.md` — evidence, grading, routing, and safety
- `cpg-channel-research/references/lark-workflow.md` — optional Bitable workflow
- `cpg-channel-research/references/category-design.md` — creating a new category
- `cpg-channel-research/scripts/run_category.sh` — one-command runner

## License

MIT

