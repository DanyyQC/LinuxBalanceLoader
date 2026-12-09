#!/bin/sh
# pscounter.sh - Append an incrementing counter to /tmp/pscounter.txt every 3 seconds
# POSIX sh compatible. Run with: /bin/sh pscounter.sh

FILE=/tmp/pscounter.txt
COUNTER=0

# Resume from last number if file exists and last line is a valid integer
if [ -f "$FILE" ]; then
    LAST=`tail -n 1 "$FILE" 2>/dev/null | tr -d ' \t\r\n'`
    case "$LAST" in
        ''|*[!0-9]*)
            COUNTER=0
            ;;
        *)
            COUNTER=$LAST
            ;;
    esac
fi

# Graceful exit on TERM/INT
trap 'exit 0' TERM INT

while :; do
    COUNTER=$((COUNTER + 1))
    printf '%s\n' "$COUNTER" >> "$FILE"
    sleep 3
done