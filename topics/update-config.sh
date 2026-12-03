#!/usr/bin/env bash
source "$(dirname "$0")/common.sh"
topic "${1:-}"
[[ $# == 3 && "$2" =~ ^[a-zA-Z0-9._-]+$ ]] || { echo "Usage: $0 TOPIC CONFIG VALUE" >&2; exit 1; }
api -X PUT "$BASE/$1/configs/$2" -d "$(jq -nc --arg v "$3" '{value:$v}')"
echo "Configuration updated"
