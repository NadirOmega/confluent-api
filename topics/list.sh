#!/usr/bin/env bash
source "$(dirname "$0")/common.sh"
url="$BASE"
while [[ -n "$url" ]]; do
  [[ "$url" == "$BASE" || "$url" == "$BASE?"* ]] || { echo "Unexpected pagination URL" >&2; exit 1; }
  result=$(api "$url")
  jq '.data[]' <<< "$result"
  url=$(jq -r '.metadata.next // empty' <<< "$result")
done
