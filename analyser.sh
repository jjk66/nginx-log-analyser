#!/usr/bin/env bash

mylogfile=$1
if [ -z "$mylogfile" ]; then
    echo "Please provide a log file to analyse"
    exit 1
fi

# Multi-platform parsing block
awk '
{
    # Accumulate counts in arraysa (associative arrays)
    ips[$1]++
    paths[$7]++
    status[$9]++

    # Safely extract user agent using quote delimiters
    split($0, parts, "\"")
    user_agents[parts[6]]++
}
END {
    # Print data format: "COUNT VALUE"
    for (i in ips)          print ips[i], i          > "/tmp/nginx_ips"
    for (p in paths)        print paths[p], p        > "/tmp/nginx_paths"
    for (s in status)       print status[s], s       > "/tmp/nginx_status"
    for (u in user_agents)  print user_agents[u], u  > "/tmp/nginx_ua"
}' "$mylogfile"

# Format and sort the outputs externally for global compatibility
echo "Top 5 IP addresses with the most requests:"
sort -nr /tmp/nginx_ips | head -n 5 | awk '{printf "%s - %7d requests\n", $2, $1}'
echo ""

echo "Top 5 most requested paths:"
sort -nr /tmp/nginx_paths | head -n 5 | awk '{printf "%s - %7d requests\n", $2, $1}'
echo ""

echo "Top 5 response status codes:"
sort -nr /tmp/nginx_status | head -n 5 | awk '{printf "%s - %7d responses\n", $2, $1}'
echo ""

echo "Top 5 user agents:"
sort -nr /tmp/nginx_ua | head -n 5 | awk '{printf "%s - %7d requests\n", substr($0, index($0,$2)), $1}'

# Clean up temporary files
rm -f /tmp/nginx_ips /tmp/nginx_paths /tmp/nginx_status /tmp/nginx_ua
