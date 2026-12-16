---
name: cpg-research
description: Natural-language front door for planning and running CPG category research. Use when a user says they want to research a product category, find brands or channels, review a channel plan, start an approved full run, or write approved results to Lark. Hide YAML and CLI mechanics unless the user asks for technical details.
---

# CPG Research OS

Operate an evidence-native category intelligence and prospect discovery system through natural conversation. Internally preserve rigorous source validation, approval, entity resolution, channel completion, and authorization boundaries; externally keep the user experience simple.

Let the user operate the research workflow through ordinary conversation. Do not make them manage commands, YAML, channel IDs, file paths, or approval fields unless they ask.

## Conversation flow

### 1. User names a category

Examples: `我想调研宠物食品` or `帮我找美国的功能饮料品牌`.

- If an approved maintained category plan already exists, briefly summarize it and ask whether to use it or refresh the plan.
- Otherwise follow `$cpg-category-planner`: research ordinary and category-special channels, validate sources with small samples, and present a concise plan for review.
- Keep technical artifacts in the workspace, but show the user only the useful decisions: target brands, recommended channels, special channels, omitted channels, completion standards, risks/costs, and proposed run order.
- End the planning turn by asking whether the plan is approved. Do not start the full run yet.

### 2. User approves in natural language

Examples: `可以`、`没问题，开始吧`、`按这个计划跑`.

- Treat this as approval of the most recently presented plan only.
- Record the approval in the plan artifact with the user/team identity when known and the current date. Do not ask the user to edit YAML.
- Follow `$cpg-channel-research` and run every approved channel, including category-specific channels, to its completion boundary.
- Continue across channels without asking for step-by-step confirmation.
- Default to local results. Do not use paid tools, collect personal contact data, create CRM contacts, or send outreach without separate authorization.

### 3. User asks to write results

Examples: `写进飞书` or `把结果导入 Lark`.

- Validate the destination, permissions, schema mapping, quota state, and dry-run before writing.
- Write only researched company/partner results in batches, then perform one aggregate readback.
- If the destination is missing or ambiguous, ask only for the missing information.
- A request to write research results does not authorize contact enrichment, CRM contact creation, paid tools, or outreach.

## Response style

- Lead with the plan or result, not implementation details.
- Use plain category/channel names rather than numeric IDs unless numbers help match an existing table.
- Do not show commands, YAML, directory layouts, or environment-variable setup in the normal flow.
- Explain technical setup only when the user asks, or when a concrete missing configuration blocks progress.
- During long runs, give concise progress updates and complete the authorized work without requiring the user to supervise each channel.

## Approval discipline

- `可以` approves only the plan currently shown in the conversation; it does not authorize a materially different category, paid spend, personal data, CRM contacts, or outreach.
- If the plan changes materially after approval, show the change and request approval again.
- Preserve completed outputs when blocked.

