#!/bin/bash
set -eu
TOPIC="${1:?Usage: bash update.sh TOPIC}"
curl -sS --fail-with-body -u "$API_KEY:$API_SECRET" \
  -X PUT "$REST_ENDPOINT/kafka/v3/clusters/$CLUSTER_ID/topics/$TOPIC/configs/retention.ms" \
  -H "Content-Type: application/json" \
  -d '{"value": "259200000"}'
