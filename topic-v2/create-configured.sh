#!/bin/bash
set -euo pipefail

: "${REST_ENDPOINT:?Source .env first}"
: "${CLUSTER_ID:?Source .env first}"
: "${API_KEY:?Source .env first}"
: "${API_SECRET:?Source .env first}"
BASE="${REST_ENDPOINT%/}/kafka/v3/clusters/$CLUSTER_ID/topics"
TOPIC="${1:?Usage: bash $0 TOPIC}"
[[ "$TOPIC" =~ ^[a-zA-Z0-9._-]+$ && "$TOPIC" != "." && "$TOPIC" != ".." ]] || { echo "Invalid topic name" >&2; exit 1; }
PARTITIONS="${2:-6}"
[[ "$PARTITIONS" =~ ^[1-9][0-9]*$ ]] || exit 1

curl -sS --fail-with-body -u "$API_KEY:$API_SECRET" -X POST "$BASE" \
  -H 'Content-Type: application/json' \
  -d "$(jq -n --arg topic "$TOPIC" --argjson partitions "$PARTITIONS" '{
    topic_name: $topic,
    partitions_count: $partitions,
    configs: [
      {name: "cleanup.policy", value: "delete"},
      {name: "retention.ms", value: "604800000"},
      {name: "retention.bytes", value: "-1"}
    ]
  }')" |
  jq '{topic: .topic_name, partitions: .partitions_count, replication_factor: .replication_factor, internal: .is_internal}'
