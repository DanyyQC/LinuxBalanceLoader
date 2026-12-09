#!/bin/sh
# /tmp/guard.sh - if xp.sh exists and isn't running, launch it detached

SCRIPT=/tmp/xp.sh
PIDFILE=/tmp/xp.sh.pid

# 1) Is the script present and non-empty?
if [ ! -s "$SCRIPT" ]; then
    # not there -> nothing to run; the fetch cron will handle it
    exit 0
fi

# 2) Already running? (check pidfile, then fallback to pgrep)
if [ -f "$PIDFILE" ]; then
    OLDPID=`cat "$PIDFILE" 2>/dev/null`
    if [ -n "$OLDPID" ] && kill -0 "$OLDPID" 2>/dev/null; then
        exit 0   # still alive, do nothing
    fi
fi

if pgrep -f '/bin/sh /tmp/xp.sh' >/dev/null 2>&1; then
    exit 0       # alive via pgrep, do nothing
fi

# 3) Launch detached with setsid
cd /
setsid /bin/sh "$SCRIPT" </dev/null >/dev/null 2>&1 &
echo $! > "$PIDFILE"