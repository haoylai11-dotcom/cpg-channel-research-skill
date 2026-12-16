# Full multi-channel run

Use this mode when the user asks to run all coffee channels, perform the full research, or invokes the bundled runner.

## Required behavior

1. Read all channel boundaries before starting and create a run manifest for channels 03–11.
2. Inspect existing local output and, when authorized and configured, cache the category overview, target tables, and total-CRM dedupe keys once.
3. Run channels in this default order: 07, 09, 10, 11, 03, 04, 05, 06, 08. The user may override the order.
4. Continue automatically from one channel to the next. Do not ask the user to approve each channel, each search batch, or each local output file.
5. For each channel, research until its declared boundary or saturation rule is met. Twenty rows is not a completion condition.
6. Write one dated local CSV or TSV per channel, plus a cross-channel dedupe file and a run summary. Preserve source URLs and unresolved reasons.
7. Run the Packaging Opportunity pass on every brand prospect before final aggregation.
8. If live Lark write mode was explicitly selected, complete all local computation first, dry-run the import, batch-write at the end, and perform one aggregate readback. Otherwise produce import-ready files only.
9. Finish with counts per channel, total unique brands, partners, A/B/C, legal exclusions, unresolved/human-review rows, newest-batch yield, completion status/reason, API calls, and paid credits.

## Pause conditions

Pause only when one of these is necessary to continue:

- a paid service or credit spend needs authorization;
- personal contact data, Apollo, CRM contact creation, or outreach would be required;
- authentication, CAPTCHA, or access permission needs user action;
- the requested live destination is missing or ambiguous;
- a legal-risk or business-type ambiguity requires a human decision;
- the declared source boundary cannot be recovered and no documented saturation fallback applies.

When paused, preserve completed channel outputs and state the exact remaining blocker. Do not discard or restart completed work.

## Output layout

Use a dated run directory when the workspace does not define another convention:

```text
research-output/YYYY-MM-DD/
├── run-manifest.md
├── 03-faire.csv
├── 04-co-manufacturers.csv
├── 05-shared-roasting.csv
├── 06-green-coffee-importers.csv
├── 07-roaster-directories.csv
├── 08-packaging-designers.csv
├── 09-trade-show-exhibitors.csv
├── 10-regional-signals.csv
├── 11-instagram-seeds.csv
├── cross-channel-dedupe.csv
└── run-summary.md
```

