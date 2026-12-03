#!/usr/bin/env bash
source "$(dirname "$0")/common.sh"
topic "${1:-}"
api "$BASE/$1/configs" | jq .
