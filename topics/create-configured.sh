#!/usr/bin/env bash
source "$(dirname "$0")/common.sh"
topic "${1:-}"
n=${2:-6}; count "$n"
dry=false
case "${3:-}" in --dry-run) dry=true;; "") ;; *) exit 1;; esac
api -X POST "$BASE" -d "$(jq -nc --arg t "$1" --argjson n "$n" --argjson dry "$dry" '{topic_name:$t,partitions_count:$n,validate_only:$dry,configs:[{name:"cleanup.policy",value:"delete"},{name:"retention.ms",value:"604800000"},{name:"retention.bytes",value:"-1"},{name:"max.message.bytes",value:"2097164"}]}')" | jq .
