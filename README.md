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

## Run every channel with one command

From the cloned repository, run:

```bash
./run-all.sh /path/to/your/research-workspace
```

This runs channels 03–11 continuously, performs cross-channel deduplication and packaging-opportunity analysis, and writes dated local, import-ready files. It does not stop after an arbitrary number of rows or ask for approval between channels.

To opt in to a final batched write to the Lark tables configured in the workspace `.env`:

```bash
./run-all.sh --write-lark /path/to/your/research-workspace
```

The `--write-lark` flag authorizes only the final company/partner table write. Paid enrichment, personal contact lookup, CRM contact creation, and outreach remain excluded.

If the repository was deleted after installation, call the installed runner directly:

```bash
~/.codex/skills/coffee-channel-research/scripts/run_all_channels.sh /path/to/your/research-workspace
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
- `coffee-channel-research/references/full-run.md` — autonomous 03–11 orchestration and output contract
- `coffee-channel-research/scripts/run_all_channels.sh` — one-command runner

## License

MIT

