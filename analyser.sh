#!/usr/bin/env bash

# Analyse a given nginx log file and report the top five requested:
# - provide the top 5 IP addresses with the most requests
# - provide the top 5 most requested paths
# - provide the top 5 response status codes
# - provide the top 5 users agents

mylogfile=$1

if [ -z "$mylogfile" ]; then
  echo "Please provide a log file to analyse"
  exit 1
fi

# Extract the relevant information
top_ips=$(awk '{print $1}' "$mylogfile" | sort | uniq -c | sort -nr | head -n 5)
top_paths=$(awk '{print $7}' "$mylogfile" | sort | uniq -c | sort -nr | head -n 5)
top_status_codes=$(awk '{print $9}' "$mylogfile" | sort | uniq -c | sort -nr | head -n 5)
top_user_agents=$(awk -F\" '{print $6}' "$mylogfile" | sort | uniq -c | sort -nr | head -n 5)

# Print the results
echo "Top 5 IP addresses with the most requests:"
echo "$top_ips"
echo ""
echo "Top 5 most requested paths:"
echo "$top_paths"
echo ""
echo "Top 5 response status codes:"
echo "$top_status_codes"
echo ""
echo "Top 5 user agents:"
echo "$top_user_agents"