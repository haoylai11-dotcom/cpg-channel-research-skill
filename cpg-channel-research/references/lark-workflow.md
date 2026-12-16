# Optional Lark workflow

Use this only when the user selects live Lark/Feishu Bitable output. Read `.env.example`; never hardcode credentials, base tokens, or table IDs.

## Structure

Use one table per configured discovery channel, plus a category overview and total CRM. Keep discovery, grading, and approved-contact stages in views/fields rather than separate tables.

Recommended views:

1. `01 新发现`
2. `02 搜索分级`
3. `03 联系人` — only human-approved A/B brands eligible for separately authorized contact enrichment

Channel partners never enter the brand CRM merely because they can refer brands.

## Promotion gates

- Discovery to grading: deduplicated entity with a source URL.
- Grading to human review: resolved business type and evidence-backed product/packaging result, or an exact unresolved reason.
- Human review to contact enrichment: A/B brand explicitly approved by a human.
- Contact to total CRM: verified contact/company, still eligible, and customer/current-deal domain dedupe passes.

## API safety

- Use `FEISHU_BASE_URL` from `.env`; Lark international defaults to `https://open.larksuite.com`.
- Track calls and stop at `FEISHU_STOP_AT_CALLS`.
- Fetch required tables once at the maximum supported page size and cache locally.
- Perform all matching, validation, planning, and dry-run locally.
- Use batch create/update only, capped by `FEISHU_BATCH_SIZE` and platform limits.
- Perform one aggregate readback after final write.
- If writes fail, save dated import-ready files and report the blocker; do not hide blank rows or partial imports.

