# Porting the method to another CPG category

Reuse the workflow rather than copying coffee companies or coffee-specific assumptions.

## Keep unchanged

- One channel table/dataset with discovery, enrichment/grading, and approved-contact views.
- Domain-first dedupe with normalized-name fallback.
- Evidence types and `unknown` behavior.
- Brand/partner/peer/exclusion routing.
- Packaging Opportunity pass.
- Human gate before paid enrichment and CRM promotion.
- Bounded-source or measured-saturation completion.
- Dry-run, batch writes, aggregate readback, and run accounting when an API is used.

## Replace for the new category

- Target product and what counts as the brand's own retail line.
- Category-specific directories, marketplaces, awards, accelerators, trade shows, media, regional sources, and social seed accounts.
- Fixed search terms and per-source pagination/sample limits.
- Qualifying packaging examples and category-specific packaging changes.
- Channel boundaries and expected refresh cadence.

## Porting checklist

1. Define the category TA and explicit non-targets.
2. Select channels by how they reveal brands or referrers; do not copy a coffee channel with no category equivalent.
3. Declare each channel's source boundary and completion rule before the run.
4. Define Packaging Opportunity signals for the category.
5. Create the category overview and channel tables/datasets using the standard workflow.
6. Pilot each channel, measure unique-qualified yield, and adjust boundaries before the formal run.
7. Record the final method as the category's maintained overview.

For tea, likely replacements include tea marketplaces/directories, specialty-tea awards, tea importers, tea co-packers, tea trade shows, and tea-focused social parent accounts. Verify that every source currently exists before adopting it.

