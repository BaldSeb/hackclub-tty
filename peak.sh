#!/usr/bin/env bash

API="https://hackclub.com/api/v1/events"

events=$(curl -fsSL "$API")

if [ -z "$events" ]; then
    echo "somehow theres no events."
    exit 1
fi

echo "$events" | jq -r '.data[] |
    "Event: \(.name)
    Status: \(.status)
    Start: \(.start_time)
    URL: \(.url)
    --"'
