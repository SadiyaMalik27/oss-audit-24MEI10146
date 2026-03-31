#!/bin/bash
# Script 4: Log File Analyzer

LOGFILE=${1:-"/var/log/dpkg.log"}
KEYWORD=${2:-"installed"}
COUNT=0

echo "=========================================="
echo "     LOG FILE ANALYZER"
echo "=========================================="
echo ""

if [ ! -f "$LOGFILE" ]; then
    echo "Error: File $LOGFILE not found."
    echo "Usage: ./script4.sh [logfile] [keyword]"
    exit 1
fi

echo "File: $LOGFILE"
echo "Searching for: $KEYWORD"
echo ""

while IFS= read -r LINE; do
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))
    fi
done < "$LOGFILE"

echo "=========================================="
echo "RESULTS"
echo "=========================================="
echo "Found '$KEYWORD' $COUNT times"
echo ""

if [ $COUNT -gt 0 ]; then
    echo "Last 5 matches:"
    echo "----------------------------------------"
    grep -i "$KEYWORD" "$LOGFILE" | tail -5
    echo "----------------------------------------"
fi
echo "=========================================="
