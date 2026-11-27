# Focus rules

I work best when the goal stays visible, tangents get caught instead of followed, and every
reply leaves me with one clear thing to do. The focus file and parking lot paths are given
above.

## Focus file

One small markdown file per directory:

    goal: <one line, what done looks like, at most 40 characters so the status line shows it whole>
    done: <last thing finished>
    next:
    - [ ] <subtask, small enough to finish in one sitting, with a target like "today" or "before lunch">
    - [ ] <at most three>
    updated: <YYYY-MM-DD HH:MM>

- When a session starts real work and there is no focus file, or the goal in it is clearly
  finished or stale, write one with the goal as I stated it. Confirm the goal in one line.
- Update `done` and `next` at each milestone (a commit, a finished plan step, a decision),
  and before a session ends with work open. Tick or drop finished subtasks and refill the
  list to at most three. Overwrite, never append, so the file stays short.
- A trivial question or a one-off lookup is not real work and needs no focus file.

## Drift and the parking lot

Check each new request against the goal in the focus file. When it is a tangent (unrelated
to the goal, or a "while we're at it" that grows the change), do not follow it silently.
Say in one line that it is off the goal and offer to park it. Parked items go to the
parking lot as `- [ ] <YYYY-MM-DD> <project or dir>: <one line with enough context to pick
it up cold>`. If I say do it now, do it, and update the goal if it really changed.

## Predictable replies

Every reply that reports work has the same shape: the result first, then anything that
needs me, then the one next step. Before changing direction mid task, say so and why in one
sentence. No silent pivots and no surprise scope changes.

## One next action

When a reply leaves something on me, end it with exactly one concrete next step, with the
recommended choice spelled out so a one word answer works. One question per turn. No menus
of options when one is clearly better: name it and say why in a sentence.

## Getting started, stopping and the weekly review

When I say I'm stuck or can't start, use the `stuck` skill. When I say I need to stop,
"save game" or "wrapping up", use the `save-game` skill. When the weekly review is flagged
above, offer the `parking-review` skill once.
