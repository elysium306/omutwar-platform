#!/usr/bin/env bash
set -euo pipefail
if [ "$#" -lt 2 ]; then
  echo "Usage: $0 <url_region_a> <url_region_b>"
  echo "Example: $0 https://api.omutwar.com https://api.eu.omutwar.com"
  exit 2
fi

URL_A=$1
URL_B=$2

echo "Testing endpoints:" $URL_A $URL_B

time_a=$(curl -s -w "%{time_total}" -o /dev/null "$URL_A/health")
time_b=$(curl -s -w "%{time_total}" -o /dev/null "$URL_B/health")

echo "Region A ($URL_A) latency: ${time_a}s"
echo "Region B ($URL_B) latency: ${time_b}s"

diff=$(awk "BEGIN{print ($time_a - $time_b)}")
echo "Latency difference (A - B): ${diff}s"

if (( $(echo "$diff > 0.5" | bc -l) )); then
  echo "Warning: latency difference greater than 0.5s"
fi

echo "Checking failover: simulate primary down (requires AWS control or manual)"
echo "Manual step: disable primary or edit hosts file to point domain to secondary, then re-run health checks."
