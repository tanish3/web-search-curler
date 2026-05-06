#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 1 ]; then
  echo "Usage: scripts/fetch.sh <url>" >&2
  exit 1
fi

curl -L --fail --silent --show-error --max-time 20 --compressed "$1"
