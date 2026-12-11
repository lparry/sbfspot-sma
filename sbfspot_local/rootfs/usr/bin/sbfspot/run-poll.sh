#!/bin/bash
# One SBFspot spot read, then a status message for Home Assistant.
# "force" polls even when SBFspot thinks it's dark.
. /usr/bin/sbfspot/poll.env
exec 9>/tmp/sbfspot.lock
flock -n 9 || { echo "[sbfspot] previous poll still running, skipping"; exit 0; }

args=(-cfg/usr/bin/sbfspot/SBFspot.cfg -ad0 -am0 -ae0 -nosql -nocsv -mqtt)
[ "$1" = "force" ] && args+=(-finq)
[ "$LOGLEVEL" = "debug" ] && args+=(-v5) || args+=(-v2)

start=$(date +%s)
out=$(cd /usr/bin/sbfspot && timeout 120 ./SBFspot "${args[@]}" 2>&1)
rc=$?
dur=$(( $(date +%s) - start ))
echo "$out" | sed 's/^/[sbfspot] /'

if echo "$out" | grep -qiE "nothing to do|it's dark|is dark"; then
  exit 0   # night: no poll attempted, leave status alone
fi
if [ $rc -eq 0 ]; then
  result=ok
elif echo "$out" | grep -qiE "connect|bluetooth"; then
  result="no connection"
else
  result="failed (rc ${rc})"
fi
pub() { mosquitto_pub -h "$MQ_HOST" -p "$MQ_PORT" -u "$MQ_USER" -P "$MQ_PASS" "$@"; }
pub -t "$STATUS_TOPIC" -m "{\"result\":\"${result}\",\"duration\":${dur}}"
[ "$result" = ok ] && pub -r -t "${STATUS_TOPIC}/last_ok" -m "{\"last_ok\":\"$(date -Iseconds)\"}"
exit 0
