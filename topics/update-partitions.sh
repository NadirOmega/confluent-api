#!/usr/bin/env bash
source "$(dirname "$0")/common.sh"
topic "${1:-}"; count "${2:-}"
api -X PATCH "$BASE/$1" -d "$(jq -nc --argjson n "$2" '{partitions_count:$n}')" | jq .
