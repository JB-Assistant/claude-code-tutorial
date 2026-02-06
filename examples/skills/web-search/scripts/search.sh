#!/bin/bash
# Web search using Brave API

QUERY="$1"
COUNT="${2:-5}"
API_KEY="${BRAVE_API_KEY}"

if [ -z "$API_KEY" ]; then
    echo "Error: BRAVE_API_KEY not set"
    exit 1
fi

curl -s "https://api.search.brave.com/res/v1/web/search?q=${QUERY}&count=${COUNT}" \
  -H "X-Subscription-Token: ${API_KEY}" \
  -H "Accept: application/json" | jq -r '.web.results[] | "\(.title)\n\(.url)\n\(.description)\n---"'
