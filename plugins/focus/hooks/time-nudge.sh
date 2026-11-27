#!/usr/bin/env bash
# Tracks the current work streak per session and nudges at 50 and 90 minutes, then every 30.
# A gap of 30 minutes or more between turns counts as a break and resets the streak.
in=$(cat)
sid=$(jq -r '.session_id // empty' <<<"$in")
[ -n "$sid" ] || exit 0

state_dir="$HOME/.claude/focus/.state"
mkdir -p "$state_dir"
state="$state_dir/streak-$sid"

now=$(date +%s); start=$now; last=$now; fired=0
[ -f "$state" ] && read -r start last fired <"$state"
if (( now - last >= 1800 )); then start=$now; fired=0; fi

min=$(( (now - start) / 60 ))
next=$(( fired == 0 ? 50 : fired == 50 ? 90 : fired + 30 ))
msg=""
if (( min >= next )); then
  fired=$next
  msg="You have been at this for $min minutes. Good moment to stand up, drink something, and check the focus file."
fi
echo "$start $now $fired" >"$state"

[ -n "$msg" ] || exit 0
jq -n --arg m "$msg" '{systemMessage:$m}'
