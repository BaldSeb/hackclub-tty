#!/usr/bin/env bash

API="https://hackclub.com/api/v1/events"
status_filter="all"
sort_order="startDate"

events=$(curl -fsSL "$API")

if [ -z "$events" ]; then
    echo "somehow theres no events."
    echo "Fix yo wifi twin"
    exit 1
fi
while true; do
# yeah
    echo "---"
    echo "--My amazing hack club TTY--"
    echo "---"
    echo "Filter: $status_filter | sort: $sort_order"
    echo "Select something"
    echo

    select choice in "view" "filter" "sort" "exit"; do
        case $choice in
            view)
                echo "$events" | jq -r --arg status_filter "$status_filter" --arg sort_order "$sort_order" '
                    [ .data[] | select($status_filter == "all" or .status == $status_filter)]
                    | if $sort_order == "startDate" then sort_by(.startDate) | reverse
                    elif $sort_order == "announcedAt" then sort_by (.announcedAt) | reverse
                    elif $sort_order == "name" then sort_by(.name)
                    else sort_by(.startDate) | reverse end
                    | . []
                    | "Event: \(.name)
    Status: \(.status)
    Start: \(.startDate)
    End: \(.endDate)
    URL: \(.url)
    --"'
    break
    ;;
        filter)
        echo "------"
            echo "Select filter: "
            select filter in "all" "upcoming" "past" "back"; do
               case $filter in
                    all)
                        status_filter="all"; break ;;
                    upcoming)
                       status_filter="upcoming"; break ;;
                    past)
                         status_filter="ended"; break ;;
                    back)
                        break ;;
                    *)
                        echo "Note a valid option";;
                    esac
                done
                break
                ;;

        sort)
        echo "--------"
            echo "Select sort thingie: "
            select sort in "Start Date" "announced at" "name" "back"; do
                case $sort in
                    "Start Date")
                        sort_order="startDate"; break ;;
                    "announced at")
                        sort_order="announcedAt"; break ;;
                    name)
                        sort_order="name"; break ;;
                    back) break ;;
                    *)
                        echo "Not valid option" ;;
                    esac
                done
                break
                ;;

        exit)
            echo "see ya!"
            exit 0
            ;;
        *)
            echo "Not valid"
            ;;
        esac
    done
done
