#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: run_category.sh --config <category.yaml> [--write-lark] [workspace]

Runs every enabled research channel in a CPG category configuration.

Examples:
  run_category.sh --config categories/coffee.yaml ./workspace
  run_category.sh --config categories/pet-food.yaml --write-lark ./workspace

Options:
  --config FILE  Required category contract.
  --write-lark   Opt in to a final batched write to configured Lark tables.
  --dry-run      Validate inputs and print the intended Codex command.
  -h, --help     Show help.

Paid enrichment, personal contact lookup, CRM contact creation, and outreach
are never authorized by this command.
EOF
}

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
skill_dir=$(CDPATH= cd -- "$script_dir/.." && pwd)
config=""
workspace=""
write_lark=false
dry_run=false

while (($#)); do
  case "$1" in
    --config)
      shift
      [[ $# -gt 0 ]] || { echo "--config requires a file" >&2; exit 2; }
      config="$1"
      ;;
    --write-lark) write_lark=true ;;
    --dry-run) dry_run=true ;;
    -h|--help) usage; exit 0 ;;
    -*) echo "Unknown option: $1" >&2; usage >&2; exit 2 ;;
    *)
      [[ -z "$workspace" ]] || { echo "Only one workspace may be supplied." >&2; exit 2; }
      workspace="$1"
      ;;
  esac
  shift
done

[[ -n "$config" ]] || { echo "--config is required" >&2; usage >&2; exit 2; }
[[ -n "$workspace" ]] || workspace="$PWD"

if [[ ! -f "$config" && -f "$skill_dir/$config" ]]; then
  config="$skill_dir/$config"
fi

[[ -f "$config" ]] || { echo "Category config not found: $config" >&2; exit 2; }
[[ -d "$workspace" ]] || { echo "Workspace does not exist: $workspace" >&2; exit 2; }
command -v codex >/dev/null 2>&1 || { echo "Codex CLI was not found on PATH." >&2; exit 127; }

config=$(CDPATH= cd -- "$(dirname -- "$config")" && pwd)/$(basename -- "$config")
workspace=$(CDPATH= cd -- "$workspace" && pwd)

if ! awk '
  /^approval:[[:space:]]*$/ { in_approval=1; next }
  in_approval && /^[^[:space:]]/ { in_approval=0 }
  in_approval && /^[[:space:]]+status:[[:space:]]*approved([[:space:]]*#.*)?$/ { approved=1 }
  in_approval && /^[[:space:]]+approved_by:/ {
    value=$0; sub(/^[^:]+:[[:space:]]*/, "", value); sub(/[[:space:]]*#.*/, "", value); gsub(/[[:space:]"]/, "", value)
    if (length(value) > 0) approver=1
  }
  in_approval && /^[[:space:]]+approved_at:/ {
    value=$0; sub(/^[^:]+:[[:space:]]*/, "", value); sub(/[[:space:]]*#.*/, "", value); gsub(/[[:space:]"]/, "", value)
    if (value ~ /^[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]$/) date=1
  }
  END { exit (approved && approver && date) ? 0 : 1 }
' "$config"; then
  echo "Category plan is not approved: $config" >&2
  echo "Review the planner outputs, then set status=approved and fill approved_by plus an ISO approved_at date." >&2
  exit 3
fi

if ! awk '
  /^special_channel_review:[[:space:]]*$/ { in_review=1; next }
  in_review && /^[^[:space:]]/ { in_review=0 }
  in_review && /^[[:space:]]+conclusion:[[:space:]]*"?(found|none_found|legacy_preset)"?([[:space:]]*#.*)?$/ { reviewed=1 }
  END { exit reviewed ? 0 : 1 }
' "$config"; then
  echo "Special-channel review is missing: $config" >&2
  echo "Run cpg-category-planner and record conclusion as found or none_found before approval." >&2
  exit 4
fi

if [[ "$write_lark" == true ]]; then
  destination_instruction="The user explicitly selected live Lark write mode. Validate the workspace .env and schema mapping, finish all local computation, perform a dry-run, batch-write company/partner research rows only, and do one aggregate readback. Do not create CRM contacts."
else
  destination_instruction="Local-output mode only. Do not call or write Lark/Feishu APIs. Produce dated import-ready files in the workspace."
fi

prompt=$(cat <<EOF
Use \$cpg-channel-research in full-category mode with this category contract: $config

Run every enabled channel in the configuration to its declared completion boundary, following its run_order. Do not ask for channel-by-channel confirmation and do not stop at an arbitrary row count. Deduplicate across channels, apply evidence-based routing and category-specific packaging grading, run the configured Packaging Opportunity pass, and produce the manifest, per-channel outputs, cross-channel dedupe file, and summary described in references/full-run.md.

$destination_instruction

Do not spend Apollo, Apify, or other paid credits; do not collect personal contact data; do not create CRM contacts; and do not send outreach. Preserve completed outputs and report the exact authorization needed if one of those becomes necessary.
EOF
)

if [[ "$dry_run" == true ]]; then
  printf 'Config: %s\nWorkspace: %s\nWrite Lark: %s\nPrompt: %s\n' "$config" "$workspace" "$write_lark" "$prompt"
  exit 0
fi

exec codex exec --approve-for-me --sandbox workspace-write --skip-git-repo-check --cd "$workspace" "$prompt"

