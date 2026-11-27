---
name: parking-review
description: Use when the weekly parking lot review is flagged at session start, or the user asks to go through parked items, for example "parking lot review", "go through my parking lot", "/parking-review".
---

# Parking lot review

Parked tangents only stay useful when someone looks at them, so go through the open ones
once a week.

1. Read the parking lot (the path the focus harness gave at session start). List the open
   `- [ ]` items, oldest first.
2. Go through them one at a time. For each, recommend one of three and let the user decide:
   - keep: leave it open,
   - schedule: move it into a focus file's `next` list or propose a ticket for it in the user's tracker,
   - delete: it no longer matters.
3. Mark scheduled and deleted items `- [x]` with a short note, never remove lines.
4. Create the week marker the session start named (`~/.claude/focus/.state/parking-review-<ISO
   year-week>`), so the review is not offered again this week. If the user declines the
   review, create the marker anyway.
