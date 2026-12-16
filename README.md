# CPG Research OS

**Dylign's evidence-native category intelligence and packaging prospect discovery system.**

CPG Research OS is built for Dylign's packaging BD workflow. It turns a category name into a governed research program by first verifying Dylign's current sellable packaging, mapping how that category is actually packaged, and defining the primary and secondary target accounts at their intersection. It then maps the market's discovery architecture, surfaces category-specific channels, validates sources, resolves entities across channels, evaluates packaging fit and commercial triggers, and carries approved results into an operational research system—all through natural-language conversation.

It is designed for teams that need more than a scraped list. Every channel has an explicit boundary, every judgment is source-grounded, every research plan passes a human approval gate, and every formal run ends on reproducible coverage or measured saturation rather than an arbitrary row target.

Included category models: coffee, pet food, and tea. The architecture supports additional CPG categories without copying coffee-specific assumptions. The public repository contains no credentials, CRM records, customer data, or private research output.

## Core capabilities

- **Category Intelligence Layer** — translates a product category into target products, exclusions, packaging-fit logic, commercial signals, and a prioritized research thesis.
- **Adaptive Channel Architecture** — combines reusable discovery patterns with a mandatory scan for category-native channels such as regulatory registries, certification ecosystems, professional recommendation networks, specialist distributors, buying groups, awards, subscriptions, laboratories, and associations.
- **Source Reconnaissance** — verifies that proposed sources exist, samples their relevance, estimates incremental yield and overlap, and records access, freshness, geographic, and cost constraints before scale-up.
- **Human-Governed Execution** — presents the research strategy first, records explicit approval, and rejects unapproved or materially changed plans.
- **Evidence-Native Entity Resolution** — separates discovery evidence, official product evidence, packaging evidence, recent signals, and unresolved questions while deduplicating brands across channels.
- **Packaging Opportunity Engine** — detects observable triggers such as label-to-custom conversion, new or seasonal SKUs, low-MOQ launches, format changes, certification updates, expansion, and packaging standardization.
- **Coverage-Based Completion** — closes finite sources by exhaustion and open-ended sources by declared saturation rules; “20 companies” is treated as a pilot, not completion.
- **Operational Handoff** — produces channel-level outputs, cross-channel dedupe, decision-ready summaries, and an optional governed Lark/Feishu write path.
- **Safety and Cost Controls** — paid enrichment, personal contact data, CRM contacts, and outreach remain separately authorized stages.

## System architecture

```text
Natural-language request
        ↓
Category & Special-Channel Intelligence
        ↓
Human Review / Approval Gate
        ↓
Multi-Channel Research Orchestration
        ↓
Evidence, Grading & Packaging Opportunity
        ↓
Cross-Channel Resolution and Optional Lark Handoff
```

中文用户请先阅读：[三句话使用教程](docs/zh-CN-tutorial.md)。需要连接多维表格时，请阅读：[写入飞书完整教程](docs/zh-CN-lark-guide.md)。

## The entire user experience

Talk to Codex normally:

```text
我想调研美国宠物食品这个品类。
```

Codex first researches the ordinary and category-special channels and shows a concise plan. If it looks right, reply:

```text
可以，按这个计划开始跑。
```

When the research is complete, optionally say:

```text
把结果写入飞书。
```

The `$cpg-research` front door handles channel intelligence, approval records, orchestration, and handoff. Users do not need to edit YAML, manage channel IDs, or run commands in the normal workflow.

## Installation

```bash
git clone https://github.com/haoylai11-dotcom/cpg-channel-research-skill.git
mkdir -p ~/.codex/skills
cp -R cpg-channel-research-skill/cpg-channel-research ~/.codex/skills/
cp -R cpg-channel-research-skill/cpg-category-planner ~/.codex/skills/
cp -R cpg-channel-research-skill/cpg-research ~/.codex/skills/
```

Restart Codex and talk to `$cpg-research`. The planning and execution skills remain modular internal layers for advanced users and maintainers.

## Advanced and developer usage

Everything below is optional. Ordinary users can stop after installation and use natural language.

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
- `cpg-research/SKILL.md` — natural-language front door for ordinary users
- `cpg-channel-research/categories/` — category contracts
- `cpg-channel-research/references/channel-framework.md` — reusable channel types
- `cpg-channel-research/references/research-policy.md` — evidence, grading, routing, and safety
- `cpg-channel-research/references/lark-workflow.md` — optional Bitable workflow
- `cpg-channel-research/references/category-design.md` — creating a new category
- `cpg-channel-research/scripts/run_category.sh` — one-command runner

## License

MIT

