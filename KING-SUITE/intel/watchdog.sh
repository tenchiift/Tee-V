#!/bin/bash
# SR Legacy Watchdog — monitors kingid playlist resurrection, no login needed.
# Usage: ./watchdog.sh [interval_seconds]   (default 900 = 15 min)
ID="akmalizzat0701"
BASE="https://kingid.vercel.app"
LOG="$(dirname "$0")/watchdog.log"
STATE="/tmp/sr_watchdog_state"
INTERVAL="${1:-900}"

notify(){ echo "[$(date '+%d/%m %H:%M')] $1" >> "$LOG"; case "$(uname)" in Darwin) osascript -e "display notification \"$1\" with title \"SR Legacy\""; say "$1";; Linux) command -v notify-send >/dev/null && notify-send "SR Legacy" "$1";; esac; }

while true; do
  meta=$(curl -s -m 20 "$BASE/api/id?id=$ID")
  url=$(echo "$meta" | grep -oE '"url": *"[^"]+"' | cut -d'"' -f4)
  sig="$url"
  [ -n "$url" ] && body=$(curl -sL -m 30 "$url" | head -c 4000) && echo "$body" | grep -q "#EXTM3U" && sig="$url:LIVE_M3U" || sig="$sig:DEAD"
  prev=$(cat "$STATE" 2>/dev/null)
  if [ -z "$prev" ]; then echo "$sig" > "$STATE"; notify "Watchdog armed. Current: $( [[ "$sig" == *LIVE_M3U ]] && echo ALIVE || echo DEAD ) ($url)"; 
  elif [ "$sig" != "$prev" ]; then echo "$sig" > "$STATE"; [[ "$sig" == *LIVE_M3U ]] && notify "🎉 PLAYLIST RESTORED — put OTT Navigator back on: $BASE/id/$ID" || notify "⚠ Change detected upstream: $url"
  fi
  sleep "$INTERVAL"
done
