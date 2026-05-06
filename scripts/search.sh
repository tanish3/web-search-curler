#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 1 ]; then
  echo "Usage: scripts/search.sh <query>" >&2
  exit 1
fi

query="$*"

curl -G -L --fail --silent --show-error --max-time 20 --compressed \
  --data-urlencode "q=${query}" \
  "https://duckduckgo.com/html/"
