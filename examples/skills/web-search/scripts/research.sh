#!/bin/bash
# Deep research on a topic - runs multiple searches

TOPIC="$1"

echo "=== Researching: $TOPIC ==="
echo ""

echo "1. Overview"
bash "$(dirname "$0")/search.sh" "$TOPIC overview" 3
echo ""

echo "2. Best Practices"
bash "$(dirname "$0")/search.sh" "$TOPIC best practices" 3
echo ""

echo "3. Common Issues"
bash "$(dirname "$0")/search.sh" "$TOPIC common issues solutions" 3
