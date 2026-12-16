#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: plan_category.sh --category <name> [--geography <area>] [workspace]

Researches a category's channel landscape and creates a draft plan for human
approval. It does not run full lists or write Lark.

Options:
  --category NAME    Required CPG category.
  --geography AREA   Target geography; default: United States.
  --dry-run          Print the intended Codex command without running it.
  -h, --help         Show help.
EOF
}

category=""
geography="United States"
workspace=""
dry_run=false

while (($#)); do
  case "$1" in
    --category) shift; [[ $# -gt 0 ]] || { echo "--category requires a value" >&2; exit 2; }; category="$1" ;;
    --geography) shift; [[ $# -gt 0 ]] || { echo "--geography requires a value" >&2; exit 2; }; geography="$1" ;;
    --dry-run) dry_run=true ;;
    -h|--help) usage; exit 0 ;;
    -*) echo "Unknown option: $1" >&2; usage >&2; exit 2 ;;
    *) [[ -z "$workspace" ]] || { echo "Only one workspace may be supplied." >&2; exit 2; }; workspace="$1" ;;
  esac
  shift
done

[[ -n "$category" ]] || { echo "--category is required" >&2; usage >&2; exit 2; }
[[ -n "$workspace" ]] || workspace="$PWD"
[[ -d "$workspace" ]] || { echo "Workspace does not exist: $workspace" >&2; exit 2; }
command -v codex >/dev/null 2>&1 || { echo "Codex CLI was not found on PATH." >&2; exit 127; }

workspace=$(CDPATH= cd -- "$workspace" && pwd)
prompt="Use \$cpg-category-planner to research and propose the channel strategy for the CPG category '$category' in '$geography'. Verify proposed sources with links and use only small reconnaissance samples. You must perform the Special Channel Scan from references/planning-method.md and explicitly determine whether this category has discovery channels beyond the reusable framework. Include approved candidates as category_specific channels with their own boundaries and completion rules; document checked lenses and omitted candidates even when none qualify. Produce channel-plan.md, category.draft.yaml with approval.status=draft, and source-reconnaissance.csv under the workspace category-plans directory. Do not run full lists, write Lark, use paid APIs, collect personal contact data, create CRM contacts, or start outreach. Stop after presenting the plan for human approval."

if [[ "$dry_run" == true ]]; then
  printf 'Workspace: %s\nPrompt: %s\n' "$workspace" "$prompt"
  exit 0
fi

exec codex exec --approve-for-me --sandbox workspace-write --skip-git-repo-check --cd "$workspace" "$prompt"

