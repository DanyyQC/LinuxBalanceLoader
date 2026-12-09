#!/bin/sh
# ============================================================
# xp.sh - self-guarded launcher
# Only one instance may run. Safe to launch from cron every 5 min.
# ============================================================

PIDFILE=/tmp/xp.pid

# --- self-guard: refuse to start if another copy is alive ---
if [ -f "$PIDFILE" ]; then
    OLD=`cat "$PIDFILE" 2>/dev/null`
    if [ -n "$OLD" ] && kill -0 "$OLD" 2>/dev/null; then
        exit 0
    fi
fi
echo $$ > "$PIDFILE"
trap 'rm -f "$PIDFILE"' EXIT INT TERM HUP
# --- end guard ---


# ============================================================
# PAYLOAD — put your actual script logic below
# ============================================================

# example payload: write an incrementing counter to /tmp/ps.h every 3s
FILE=/tmp/ps.h
COUNTER=0

if [ -f "$FILE" ]; then
    LAST=`tail -n 1 "$FILE" 2>/dev/null | tr -d ' \t\r\n'`
    case "$LAST" in
        ''|*[!0-9]*) COUNTER=0 ;;
        *)           COUNTER=$LAST ;;
    esac
fi

while :; do
    COUNTER=$((COUNTER + 1))
    printf '%s\n' "$COUNTER" >> "$FILE"
    sleep 3
done
