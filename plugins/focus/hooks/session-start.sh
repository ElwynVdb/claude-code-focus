#!/usr/bin/env bash
# Re-entry: injects the focus rules and this directory's focus file, so a new, cleared or
# compacted session starts from the goal and the next step instead of from zero.
# Focus data lives in ~/.claude/focus, outside the plugin, so a plugin update never wipes it.
in=$(cat)
cwd=$(jq -r '.cwd // empty' <<<"$in")
[ -n "$cwd" ] || exit 0

dir="$HOME/.claude/focus"
focus="$dir/$(tr '/' '-' <<<"$cwd").md"
park="${FOCUS_PARKING_LOT:-$dir/parking-lot.md}"
week=$(date +%G-%V)
marker="$dir/.state/parking-review-$week"

ctx="Focus harness. Focus file for this directory: $focus"$'\n'"Parking lot: $park"
if [ -f "$focus" ]; then
  mtime=$(stat -c %Y "$focus" 2>/dev/null || stat -f %m "$focus")
  age=$(( ( $(date +%s) - mtime ) / 86400 ))
  ctx+=$'\n'"The focus file exists (last updated ${age} day(s) ago). Open with a two line re-entry: the goal and the next step from it, then ask whether that is still the plan."$'\n'"$(cat "$focus")"
else
  ctx+=$'\n'"No focus file yet for this directory."
fi

if [ -f "$park" ]; then
  open=$(grep -c '^- \[ \]' "$park")
  ctx+=$'\n'"Parking lot has $open open item(s)."
  # Friday through Sunday, so a Friday without a session still gets it at the weekend.
  if [ "$open" -gt 0 ] && [ "$(date +%u)" -ge 5 ] && [ ! -f "$marker" ]; then
    ctx+=$'\n'"Weekly parking lot review is due. Offer it once, see /parking-review. Marker: $marker"
  fi
fi

ctx+=$'\n\n'"$(cat "${CLAUDE_PLUGIN_ROOT}/rules.md")"
jq -n --arg c "$ctx" '{hookSpecificOutput:{hookEventName:"SessionStart",additionalContext:$c}}'
