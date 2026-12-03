#!/bin/bash
set -euo pipefail

: "${REST_ENDPOINT:?Source .env first}"
: "${CLUSTER_ID:?Source .env first}"
: "${API_KEY:?Source .env first}"
: "${API_SECRET:?Source .env first}"
BASE="${REST_ENDPOINT%/}/kafka/v3/clusters/$CLUSTER_ID/topics"
TOPIC="${1:?Usage: bash $0 TOPIC}"
[[ "$TOPIC" =~ ^[a-zA-Z0-9._-]+$ && "$TOPIC" != "." && "$TOPIC" != ".." ]] || { echo "Invalid topic name" >&2; exit 1; }
CONFIG="${2:?Config name required}"
VALUE="${3:?Config value required}"
[[ "$CONFIG" =~ ^[a-zA-Z0-9._-]+$ ]] || exit 1

curl -sS --fail-with-body -u "$API_KEY:$API_SECRET" -X PUT "$BASE/$TOPIC/configs/$CONFIG" \
  -H 'Content-Type: application/json' \
  -d "$(jq -n --arg value "$VALUE" '{value: $value}')" >/dev/null

curl -sS --fail-with-body -u "$API_KEY:$API_SECRET" "$BASE/$TOPIC/configs/$CONFIG" |
  jq '{topic: .topic_name, config: .name, value: .value, source: .source}'
