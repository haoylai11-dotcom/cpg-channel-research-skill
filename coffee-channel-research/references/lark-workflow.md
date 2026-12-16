# Optional Lark workflow

Use this only when the user wants Lark/Feishu Bitable as the system of record. Read `.env.example`; never hardcode credentials, base tokens, or table IDs.

## Table structure

Use one table per discovery channel, plus a category overview and a total CRM. Do not create a table per pipeline stage.

Each channel table uses at most three views:

1. `01 新发现`: every deduplicated company or partner discovered from that channel.
2. `02 搜索分级`: the same records after website/product enrichment and AI grading. Human review remains a field.
3. `03 联系人`: only human-approved A/B brands eligible for separately authorized contact enrichment.

Channel partners never enter brand CRM merely because they can refer brands.

## Recommended fields

- Identity/source: entity, official domain, source page, discovery date, company type.
- Evidence/grading: product page, packaging evidence, grade, status, eligibility, exclusion reason, exact human-review question/result.
- Founder/alumni when relevant: founder, professional profile, alumni status, evidence URL.
- Signals: recent signal, date, evidence.
- Packaging Opportunity: opportunity, outreach angle, confidence.
- Promotion: enter-summary flag, notes, enrichment status, human approval, contact-enrichment status, contact fields.

Inspect an existing schema before mapping data; do not silently create near-duplicate fields.

## Promotion gates

- Discovery to grading: entity is deduplicated and has a source URL.
- Grading to human review: entity has a resolved business type and evidence-backed product/packaging result or an explicit unresolved reason.
- Human review to contact enrichment: brand is A/B and the human-review field explicitly approves it.
- Contact to total CRM: contact and company are verified, the company is still eligible, and customer/current-deal domain dedupe passes.

## API safety and batching

- Use `FEISHU_BASE_URL` from `.env`; for Lark international use `https://open.larksuite.com`.
- Track monthly calls locally and stop at `FEISHU_STOP_AT_CALLS`.
- At task start, fetch each required table once with the maximum supported page size and cache it locally.
- Perform matching, dedupe, validation, planning, and dry-run locally.
- Use batch create/update only, capped by `FEISHU_BATCH_SIZE` and never above the platform maximum.
- Perform one aggregate readback after the final write; do not reread every record.
- If writes are unavailable, create a dated import-ready local file and report the blocker. Do not hide blank rows or partial imports.

