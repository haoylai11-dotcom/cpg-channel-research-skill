#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: run_all_channels.sh [--write-lark] [workspace]

Runs coffee research channels 03–11 with the installed
$coffee-channel-research skill.

Options:
  --write-lark  Opt in to a final batched write to the Lark tables configured
                in the workspace .env. Without this flag, output stays local.
  -h, --help    Show this help.

The run never authorizes paid enrichment, personal contact lookup, CRM contact
creation, or outreach.
EOF
}

write_lark=false
workspace=""

while (($#)); do
  case "$1" in
    --write-lark)
      write_lark=true
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    -* )
      echo "Unknown option: $1" >&2
      usage >&2
      exit 2
      ;;
    *)
      if [[ -n "$workspace" ]]; then
        echo "Only one workspace path may be supplied." >&2
        exit 2
      fi
      workspace="$1"
      ;;
  esac
  shift
done

if [[ -z "$workspace" ]]; then
  workspace="$PWD"
fi

if ! command -v codex >/dev/null 2>&1; then
  echo "Codex CLI was not found on PATH." >&2
  exit 127
fi

if [[ ! -d "$workspace" ]]; then
  echo "Workspace does not exist: $workspace" >&2
  exit 2
fi

if [[ "$write_lark" == true ]]; then
  destination_instruction="The user explicitly selected live Lark write mode. Read the workspace .env, validate the destination, perform one dry-run, then batch-write only the researched company/partner rows and do one aggregate readback. Do not create CRM contacts."
else
  destination_instruction="Local-output mode only. Do not call or write Lark/Feishu APIs. Produce dated import-ready files in the workspace."
fi

prompt=$(cat <<EOF
Use \$coffee-channel-research in full multi-channel mode. Run channels 03 through 11 to their documented completion boundaries, using the default full-run order. Do not ask for channel-by-channel confirmation and do not stop at an arbitrary row count. Deduplicate across channels, apply evidence-based routing and grading, run the Packaging Opportunity pass, and produce the full run manifest, per-channel files, cross-channel dedupe file, and final summary described in references/full-run.md.

$destination_instruction

Do not spend Apollo, Apify, or other paid credits; do not collect personal contact data; do not create CRM contacts; and do not send outreach. If any of those becomes necessary, preserve completed outputs and report the exact authorization needed.
EOF
)

exec codex exec \
  --approve-for-me \
  --sandbox workspace-write \
  --skip-git-repo-check \
  --cd "$workspace" \
  "$prompt"

