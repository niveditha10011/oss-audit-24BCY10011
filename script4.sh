#!/bin/bash
# Script 4: Log File Analyzer
# Author: Niveditha V A | Reg No: 24BCY10011
# Course: Open Source Software
# Usage: ./script4.sh /var/log/messages [keyword]

LOGFILE=$1
KEYWORD=${2:-"error"}
COUNT=0

echo "======================================================"
echo "           Log File Analyzer"
echo "======================================================"
echo ""

if [ -z "$LOGFILE" ]; then
    echo "  Usage: $0 <logfile> [keyword]"
    echo "  Example: $0 /var/log/syslog error"
    exit 1
fi

ATTEMPTS=0
MAX_ATTEMPTS=3

while [ $ATTEMPTS -lt $MAX_ATTEMPTS ]; do
    if [ -f "$LOGFILE" ]; then
        break
    else
        ATTEMPTS=$((ATTEMPTS + 1))
        echo "  Attempt $ATTEMPTS/$MAX_ATTEMPTS: File '$LOGFILE' not found."
        if [ $ATTEMPTS -lt $MAX_ATTEMPTS ]; then
            read -p "  Enter a different log file path (or press Enter to skip): " NEW_FILE
            if [ -n "$NEW_FILE" ]; then
                LOGFILE="$NEW_FILE"
            else
                break
            fi
        fi
    fi
done

if [ ! -f "$LOGFILE" ]; then
    echo ""
    echo "  Error: Could not find a valid log file after $MAX_ATTEMPTS attempts."
    exit 1
fi

if [ ! -s "$LOGFILE" ]; then
    echo "  Warning: '$LOGFILE' is empty. Nothing to analyze."
    exit 0
fi

echo "  Log File : $LOGFILE"
echo "  Keyword  : '$KEYWORD'"
echo ""
echo "------------------------------------------------------"
echo "  Scanning log file..."
echo "------------------------------------------------------"

while IFS= read -r LINE; do
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))
    fi
done < "$LOGFILE"

echo ""
echo "  Result: Keyword '$KEYWORD' found $COUNT time(s) in:"
echo "  $LOGFILE"
echo ""
echo "------------------------------------------------------"
echo "  Last 5 matching lines:"
echo "------------------------------------------------------"

MATCHES=$(grep -i "$KEYWORD" "$LOGFILE" | tail -5)

if [ -n "$MATCHES" ]; then
    echo "$MATCHES" | while IFS= read -r MATCH_LINE; do
        echo "  >> $MATCH_LINE"
    done
else
    echo "  (No matching lines found)"
fi

echo ""
echo "======================================================"
echo "  Summary: $COUNT occurrence(s) of '$KEYWORD' found."
echo "======================================================"
