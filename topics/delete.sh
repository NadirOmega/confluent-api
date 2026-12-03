#!/usr/bin/env bash
source "$(dirname "$0")/common.sh"
topic "${1:-}"
[[ "${2:-}" == --confirm ]] || { echo "Deletion is irreversible. Usage: $0 TOPIC --confirm" >&2; exit 1; }
api -X DELETE "$BASE/$1"
echo "Topic deletion requested"
