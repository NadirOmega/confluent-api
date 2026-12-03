#!/usr/bin/env bash
source "$(dirname "$0")/common.sh"
topic "${1:-}"
n=${2:-6}; count "$n"
api -X POST "$BASE" -d "$(jq -nc --arg t "$1" --argjson n "$n" '{topic_name:$t,partitions_count:$n}')" | jq .
