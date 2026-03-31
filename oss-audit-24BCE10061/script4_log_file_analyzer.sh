#!/usr/bin/env bash
# Script 4: Log File Analyzer
# Author: Shreyash Neeraj (24BCE10061)
#
# Usage:
#   ./script4_log_file_analyzer.sh /var/log/messages error
#
# What it does:
# - Reads a log file line by line
# - Counts lines containing a keyword (case-insensitive)
# - If the file is empty, retries a few times (do-while style loop)
# - Prints the last 5 matching lines at the end
#
# Concepts used:
# - command-line arguments ($1, $2)
# - while-read loop
# - if-then logic and counters
# - grep, tail

set -u

LOGFILE="${1:-}"
KEYWORD="${2:-error}"   # default keyword
COUNT=0

if [ -z "$LOGFILE" ]; then
  echo "Usage: $0 <logfile_path> [keyword]"
  exit 2
fi

if [ ! -f "$LOGFILE" ]; then
  echo "Error: File '$LOGFILE' not found."
  exit 1
fi

# --- Do-while style retry if file is empty ---
RETRIES=3
SLEEP_SEC=2

while true; do
  if [ -s "$LOGFILE" ]; then
    break
  fi

  if [ "$RETRIES" -le 0 ]; then
    echo "Error: '$LOGFILE' is empty after retries."
    exit 1
  fi

  echo "Notice: '$LOGFILE' is empty. Retrying in $SLEEP_SEC seconds... ($RETRIES left)"
  sleep "$SLEEP_SEC"
  RETRIES=$((RETRIES - 1))
done

# --- Read line by line and count matches ---
while IFS= read -r LINE; do
  if echo "$LINE" | grep -iq -- "$KEYWORD"; then
    COUNT=$((COUNT + 1))
  fi
done < "$LOGFILE"

echo "=============================================="
echo " Log Analyzer Summary"
echo "=============================================="
echo "File    : $LOGFILE"
echo "Keyword : $KEYWORD"
echo "Count   : $COUNT"
echo "----------------------------------------------"
echo "Last 5 matching lines:"

# Print last 5 matching lines (safe even if no matches)
grep -i -- "$KEYWORD" "$LOGFILE" | tail -n 5 || true

echo "=============================================="
