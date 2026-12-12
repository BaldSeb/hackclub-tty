#!/usr/bin/env bash

API="https://hackclub.com/api/v1/events"

events=$(curl -fsSL "$API")

if [ -z "$events" ]; then
    echo "somehow theres no events."
    exit 1
fi
# yeah
echo "--My amazing hack club TTY--"
echo "--"
echo "Select something"

select choice in "All" "Upcoming" "Ongoing"; do
    case $choice in
        "All")
            break
            ;;
        "Upcoming")
            events=$(echo "$events" | jq -r '.data[] | select(.status == "upcoming")')
            break
            ;;
        "Ongoing")
            events=$(echo "$events" | jq -r '.data[] | select(.status == "ongoing")')
            break
            ;;
        "ended")
            events=$(echo "$events" | jq -r '.data[] | select(.status == "ended")')
            break
            ;;
        *)
            echo "choice not valid"
            ;;
        esac
done

echo "$events" | jq -r '.data[] |
    "Event: \(.name)
    Status: \(.status)
    Start: \(.start_time)
    URL: \(.url)
    --"'
