# Coffee Channel Research Skill

An evidence-based Codex skill for finding coffee brands and referral partners across bounded research channels, grading packaging fit, recording packaging opportunities, and deciding when a channel run is actually complete.

The repository contains no API keys, CRM records, customer data, or private research output.

## Install

Clone the repository and copy the skill folder into your Codex skills directory:

```bash
git clone https://github.com/haoylai11-dotcom/coffee-channel-research-skill.git
mkdir -p ~/.codex/skills
cp -R coffee-channel-research-skill/coffee-channel-research ~/.codex/skills/
```

Restart Codex, then invoke it with a request such as:

```text
Use $coffee-channel-research to run channel 08 packaging-designer research.
```

## Configuration

The skill works without external APIs and can produce local CSV/TSV output. To connect your own Lark Bitable or optional enrichment providers:

```bash
cp .env.example .env
```

Fill only the variables you need. Never commit `.env`.

The Lark international endpoint defaults to `https://open.larksuite.com`. Table IDs are intentionally blank because every installation should point to its own Bitable.

## Safety boundaries

- Every factual judgment needs a linkable source; otherwise use `unknown`.
- Human review is required before contact enrichment or CRM promotion.
- Apollo, Apify, paid services, personal contact data, CRM writes, and outreach require separate authorization.
- The skill does not send email automatically.

## Contents

- `coffee-channel-research/SKILL.md` — skill entry point and workflow
- `coffee-channel-research/references/channels.md` — coffee channel boundaries and completion rules
- `coffee-channel-research/references/research-policy.md` — evidence, grading, routing, and safety rules
- `coffee-channel-research/references/lark-workflow.md` — optional Bitable schema and batching workflow
- `coffee-channel-research/references/category-porting.md` — adapting the method to tea or another CPG category

## License

MIT

