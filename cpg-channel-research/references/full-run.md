# Full category run

1. Read the selected YAML and all shared references it invokes.
2. Create a run manifest containing the category, enabled channels, boundaries, completion rules, destination mode, and authorization limits.
3. Cache existing outputs and dedupe keys once.
4. Run every enabled channel in the configuration's `run_order`, including category-specific IDs such as `S01`; continue automatically between channels.
5. Research each channel until its boundary or saturation rule is met. An arbitrary row target is not completion.
6. Write one dated local file per channel, a cross-channel dedupe file, and a run summary. Run the Packaging Opportunity pass before aggregation.
7. If live Lark mode was explicitly selected, finish all local work first, dry-run, batch-write at the end, and perform one aggregate readback.

## Pause only for

- paid service or credit authorization;
- personal contact data, CRM contacts, or outreach;
- authentication, CAPTCHA, or permission requiring user action;
- missing/ambiguous live destination;
- a material legal/business-type ambiguity requiring a human;
- an unrecoverable source boundary with no configured saturation fallback.

Preserve completed outputs when paused.

## Default output layout

```text
research-output/<category>/<YYYY-MM-DD>/
├── run-manifest.md
├── channels/
├── cross-channel-dedupe.csv
└── run-summary.md
```

The summary must report counts and status per channel, total unique brands, partners, A/B/C, legal exclusions, unresolved/human-review rows, newest-batch yield, completion reason, API calls, and paid credits.

