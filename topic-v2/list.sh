#!/bin/bash
set -euo pipefail

: "${REST_ENDPOINT:?Source .env first}"
: "${CLUSTER_ID:?Source .env first}"
: "${API_KEY:?Source .env first}"
: "${API_SECRET:?Source .env first}"
BASE="${REST_ENDPOINT%/}/kafka/v3/clusters/$CLUSTER_ID/topics"

# Follow pagination before formatting.
URL="$BASE"
{
  while [[ -n "$URL" ]]; do
    [[ "$URL" == "$BASE" || "$URL" == "$BASE?"* ]] || { echo "Unexpected pagination URL" >&2; exit 1; }
    PAGE=$(curl -sS --fail-with-body -u "$API_KEY:$API_SECRET" "$URL") || exit 1
    jq -c '.data[]' <<< "$PAGE" || exit 1
    URL=$(jq -r '.metadata.next // empty' <<< "$PAGE") || exit 1
  done
} | jq -sr '
  (["TOPIC", "PARTITIONS", "REPLICATION", "INTERNAL"] | @tsv),
  (sort_by(.topic_name)[] |
    [.topic_name, .partitions_count, .replication_factor, .is_internal] | @tsv)
' | if command -v column >/dev/null; then column -t -s $'\t'; else cat; fi
