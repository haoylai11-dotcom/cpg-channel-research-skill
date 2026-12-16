#!/usr/bin/env bash
set -euo pipefail

repo_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
exec "$repo_dir/cpg-channel-research/scripts/run_category.sh" \
  --config "$repo_dir/cpg-channel-research/categories/coffee.yaml" \
  "$@"

