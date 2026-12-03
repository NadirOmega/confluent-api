#!/bin/bash
set -eu
curl -sS --fail-with-body -u "$API_KEY:$API_SECRET" \
  "$REST_ENDPOINT/kafka/v3/clusters/$CLUSTER_ID/topics"
