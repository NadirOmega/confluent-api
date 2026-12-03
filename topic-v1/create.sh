#!/bin/bash
set -eu
TOPIC="${1:?Usage: bash create.sh TOPIC}"
curl -sS --fail-with-body -u "$API_KEY:$API_SECRET" \
  -X POST "$REST_ENDPOINT/kafka/v3/clusters/$CLUSTER_ID/topics" \
  -H "Content-Type: application/json" \
  -d "{
    \"topic_name\": \"$TOPIC\",
    \"partitions_count\": 3
  }"
