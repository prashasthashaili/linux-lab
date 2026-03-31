#!/bin/bash
# Script 4: Log File Analyzer
# Author: Prashastha Shaili

LOGFILE=$1
KEYWORD=${2:-"error"}
COUNT=0

if [ ! -f "$LOGFILE" ]; then
    echo "Error: File $LOGFILE not found."
    echo "Usage: ./analyzer.sh /path/to/log/file keyword"
    exit 1
fi

ATTEMPTS=0
MAX_ATTEMPTS=3
while [ ! -s "$LOGFILE" ] && [ $ATTEMPTS -lt $MAX_ATTEMPTS ]; do
    echo "File is empty. Waiting for content..."
    sleep 2
    ATTEMPTS=$((ATTEMPTS + 1))
done

if [ ! -s "$LOGFILE" ]; then
    echo "File is still empty after $MAX_ATTEMPTS attempts."
    exit 1
fi

while IFS= read -r LINE; do
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))
    fi
done < "$LOGFILE"

echo "======================================="
echo "Log Analysis Report"
echo "---------------------------------------"
echo "File        : $LOGFILE"
echo "Keyword     : $KEYWORD"
echo "Total Count : $COUNT"
echo "---------------------------------------"
echo "Last 5 matching lines:"
grep -i "$KEYWORD" "$LOGFILE" | tail -5
echo "======================================="
