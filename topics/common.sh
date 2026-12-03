#!/usr/bin/env bash
set -euo pipefail
: "${REST_ENDPOINT:?Set REST_ENDPOINT}"
: "${CLUSTER_ID:?Set CLUSTER_ID}"
: "${API_KEY:?Set API_KEY}"
: "${API_SECRET:?Set API_SECRET}"
[[ "$REST_ENDPOINT" == https://* ]] || { echo "HTTPS required" >&2; exit 1; }
[[ "$CLUSTER_ID" =~ ^lkc-[a-zA-Z0-9]+$ ]] || exit 1
command -v jq >/dev/null
BASE="${REST_ENDPOINT%/}/kafka/v3/clusters/$CLUSTER_ID/topics"
api() { curl --silent --show-error --fail-with-body --connect-timeout 10 --max-time 60 --user "$API_KEY:$API_SECRET" -H 'Content-Type: application/json' "$@"; }
topic() { [[ "${1:-}" =~ ^[a-zA-Z0-9._-]+$ && "$1" != "." && "$1" != ".." ]] || { echo "Invalid topic name" >&2; exit 1; }; }
count() { [[ "${1:-}" =~ ^[1-9][0-9]*$ ]] || { echo "Positive integer required" >&2; exit 1; }; }
