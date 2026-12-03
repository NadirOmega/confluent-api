#!/bin/bash
set -euo pipefail

: "${REST_ENDPOINT:?Source .env first}"
: "${CLUSTER_ID:?Source .env first}"
: "${API_KEY:?Source .env first}"
: "${API_SECRET:?Source .env first}"
BASE="${REST_ENDPOINT%/}/kafka/v3/clusters/$CLUSTER_ID/topics"
TOPIC="${1:?Usage: bash $0 TOPIC}"
[[ "$TOPIC" =~ ^[a-zA-Z0-9._-]+$ && "$TOPIC" != "." && "$TOPIC" != ".." ]] || { echo "Invalid topic name" >&2; exit 1; }
MODE="${2:-all}"
[[ "$MODE" == all || "$MODE" == --overrides ]] || exit 1

curl -sS --fail-with-body -u "$API_KEY:$API_SECRET" "$BASE/$TOPIC/configs" |
  jq -r --arg mode "$MODE" '
    (["CONFIG", "VALUE", "SOURCE", "READ_ONLY"] | @tsv),
    (.data | sort_by(.name)[] |
      select($mode == "all" or .source == "DYNAMIC_TOPIC_CONFIG") |
      [.name, (.value // ""), .source, .is_read_only] | @tsv)
  ' | if command -v column >/dev/null; then column -t -s $'\t'; else cat; fi
