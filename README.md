# Focus

A Claude Code plugin for brains that lose the thread. I built it for my own AuDHD, because the
hard parts of a coding session for me are rarely the code: it is remembering what I was doing
after a break, not following every interesting tangent, noticing that two hours went by, and
getting started at all.

Focus keeps the goal of the current directory visible, catches tangents and parks them instead
of following them, nudges you to take a break, and leaves every session with a restart point
for the next one.

Open [`plugins/focus/docs/explainer.html`](plugins/focus/docs/explainer.html) in a browser for
a visual walkthrough of a day with it.

## Install

You need Claude Code, `bash` and `jq`. It runs on macOS and Linux.

In Claude Code:

    /plugin marketplace add ElwynVdb/claude-code-focus
    /plugin install focus@focus-marketplace

Or from a shell:

    claude plugin marketplace add ElwynVdb/claude-code-focus
    claude plugin install focus@focus-marketplace

Start a new session. `claude plugin details focus@focus-marketplace` should list three skills
(`parking-review`, `save-game`, `stuck`) and two hooks (`SessionStart`, `Stop`).

## Daily use

- Start a session in a project and tell Claude what you are working on. It writes a focus file
  with the goal and up to three next steps, and keeps it current as you finish things.
- Come back later, or after `/clear`, and the session opens with the goal and the next step
  from that file, then asks whether that is still the plan.
- Ask for something off the goal and Claude says so in one line and offers to park it, instead
  of quietly wandering off. You can always say "do it now".
- After 50 and 90 minutes of continuous work, and every 30 minutes after that, you get a nudge
  to stand up. A gap of 30 minutes counts as a break and resets the clock.
- Say "I'm stuck" or run `/stuck` and you get one first step of about five minutes that needs
  no decisions, already set up for you.
- Say "save game", "I need to stop" or run `/save-game` before you leave. It updates the focus
  file, parks open tangents and ends with the first thing to do next time.
- Friday to Sunday the session offers a parking lot review once (`/parking-review`): go through
  parked items and keep, schedule or delete each.

Replies also follow a fixed shape: the result first, then anything that needs you, then exactly
one next step.

## Settings

`FOCUS_PARKING_LOT` sets the path of the parking lot file. The default is
`~/.claude/focus/parking-lot.md`. Set it in the `env` block of `~/.claude/settings.json` to keep
it somewhere else, for example in a notes vault.

## Data

Everything the plugin writes lives in `~/.claude/focus/`, outside the plugin, so an update never
wipes it:

- `<cwd with / replaced by ->.md`: one focus file per directory
- `parking-lot.md`: parked tangents across all projects
- `.state/`: the work streak per session and the weekly review marker

## Parts

| Part | Does |
|---|---|
| `hooks/session-start.sh` | Loads `rules.md`, the focus file for the current directory, the open parking lot count and, Friday to Sunday, the weekly review flag |
| `hooks/time-nudge.sh` | Tracks the work streak and shows the break nudge |
| `rules.md` | Focus file format, drift and parking, reply shape, one next step |
| `skills/stuck` | Turns the task into a first step of about five minutes and sets it up |
| `skills/save-game` | Leaves a restart point for the next session |
| `skills/parking-review` | Weekly pass over open parking lot items |

The behaviour lives in `rules.md` as plain text, so adjusting it to how your own head works is
a matter of editing that file.

## Status line

A plugin cannot set the status line. To show the goal and the streak, read the `goal:` line of
the focus file and the first two fields of `~/.claude/focus/.state/streak-<session id>` (start
and last turn, in epoch seconds) from your own status line script.

## Update and uninstall

    claude plugin marketplace update focus-marketplace
    claude plugin update focus@focus-marketplace

    claude plugin uninstall focus@focus-marketplace
    claude plugin marketplace remove focus-marketplace

Uninstalling leaves `~/.claude/focus/` in place. Delete it yourself if you want your focus files
and parking lot gone.

## License

MIT
