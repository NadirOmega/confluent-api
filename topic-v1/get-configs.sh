#!/bin/bash
set -eu
TOPIC="${1:?Usage: bash get-configs.sh TOPIC}"
curl -sS --fail-with-body -u "$API_KEY:$API_SECRET" \
  "$REST_ENDPOINT/kafka/v3/clusters/$CLUSTER_ID/topics/$TOPIC/configs"
