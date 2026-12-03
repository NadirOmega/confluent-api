#!/bin/bash
set -euo pipefail

: "${REST_ENDPOINT:?Source .env first}"
: "${CLUSTER_ID:?Source .env first}"
: "${API_KEY:?Source .env first}"
: "${API_SECRET:?Source .env first}"
BASE="${REST_ENDPOINT%/}/kafka/v3/clusters/$CLUSTER_ID/topics"
TOPIC="${1:?Usage: bash $0 TOPIC}"
[[ "$TOPIC" =~ ^[a-zA-Z0-9._-]+$ && "$TOPIC" != "." && "$TOPIC" != ".." ]] || { echo "Invalid topic name" >&2; exit 1; }
read -r -p "Delete $TOPIC permanently? (yes/no): " CONFIRM
[[ "$CONFIRM" == yes ]] || exit 1

curl -sS --fail-with-body -u "$API_KEY:$API_SECRET" -X DELETE "$BASE/$TOPIC" >/dev/null
jq -n --arg topic "$TOPIC" '{topic: $topic, status: "deletion_requested"}'
