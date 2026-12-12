#!/usr/bin/env bash

API="https://hackclub.com/api/v1/events"
status_filter="all"

events=$(curl -fsSL "$API")

if [ -z "$events" ]; then
    echo "somehow theres no events."
    echo "Fix yo wifi twin"
    exit 1
fi
# yeah
echo "--My amazing hack club TTY--"
echo "Filter: $status_filter | sort: $sort_order"
echo "Select something"

select choice in "All" "Upcoming" "Ongoing" "Ended"; do
    case $choice in
        "All")
            status_filter="all"
            break
            ;;
        "Upcoming")
            status_filter="upcoming"
            break
            ;;
        "Ongoing")
            status_filter="ongoing"
            break
            ;;
        "Ended")
            status_filter="ended"
            break
            ;;
        *)
            echo "choice not valid"
            ;;
        esac
done

echo "$events" | jq -r --arg status_filter "$status_filter" '
    .data []
    | select($status_filter == "all" or .status == $status_filter)
    | "Event: \(.name)
    Status: \(.status)
    Start: \(.startDate)
    End: \(.endDate)
    URL: \(.url)
    --"'
