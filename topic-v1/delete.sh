#!/bin/bash
set -eu
TOPIC="${1:?Usage: bash delete.sh TOPIC}"
read -r -p "Delete $TOPIC permanently? (yes/no): " CONFIRM
[[ "$CONFIRM" == yes ]] || exit 1
curl -sS --fail-with-body -u "$API_KEY:$API_SECRET" \
  -X DELETE "$REST_ENDPOINT/kafka/v3/clusters/$CLUSTER_ID/topics/$TOPIC"
