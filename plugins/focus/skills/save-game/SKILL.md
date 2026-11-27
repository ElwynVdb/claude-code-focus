---
name: save-game
description: Use when the user wants to stop or pause work and pick it up cleanly later, for example "save game", "I need to stop", "wrapping up", "end of day", "/save-game". Updates the focus file, parks open tangents and ends with the first thing to do next time.
---

# Save game

Leave a restart point the next session reads at start. Keep the whole thing short.

1. Update the focus file for this directory (the path the focus harness gave at session
   start): `done` with what was finished, `next` with the subtasks to start with next time,
   at most three, and `updated` with the current time. Overwrite the file.
2. Park every tangent from this session that is still open in the parking lot, one line
   each with enough context to pick it up cold.
3. If the repo has uncommitted changes, say so in one line with the files. Do not commit
   them: committing is the user's call.
4. End with exactly one line: the first thing to do next time.
