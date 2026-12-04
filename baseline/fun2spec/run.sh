#!/usr/bin/env bash
# Usage: bash baseline/fun2spec/run.sh [naturalness|buggyasrts|buggycodes|c2s_aug|all] [runner options]
set -euo pipefail
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
cd "$REPO_ROOT"
DATASET="${1:-naturalness}"
if [ "$#" -gt 0 ]; then shift; fi
case "$DATASET" in
  all) DATASETS=(naturalness buggyasrts buggycodes c2s_aug) ;;
  naturalness|buggyasrts|buggycodes|c2s_aug) DATASETS=("$DATASET") ;;
  *) echo "Unknown dataset: $DATASET" >&2; exit 2 ;;
esac
for dataset in "${DATASETS[@]}"; do
  codedir="javacodes/fun2spec/$dataset"
  mkdir -p "$codedir"
  while IFS= read -r -d '' source; do
    relative="${source#datasets/}"
    prefix="${relative%.java}"
    prefix="${prefix//\//.}"
    # Check each source, rather than treating a partially populated directory as complete.
    if ! compgen -G "$codedir/${prefix}*onedown.java.*" > /dev/null; then
      python3 utils/dispatch.py --infile "$source" --datasets datasets --outdir "$codedir" --write
    fi
  done < <(find "datasets/$dataset" -name '*.java' -print0 | sort -z)
  selection_args=()
  if [ "$dataset" = buggycodes ]; then selection_args=(--keep-compile-fallback); fi
  python3 baseline/fun2spec/run_java.py \
    --codedir "$codedir" --datasets datasets \
    --resultdir "${RESULT_ROOT:-results/fun2spec-v2}/$dataset" \
    --modellist "${MODEL:-gpt-oss-api}" --temp "${TEMP:-0.6}" \
    --max-retries 5 --max-tokens 4096 --write --resume "${selection_args[@]}" "$@"
done
