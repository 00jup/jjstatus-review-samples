# JJStatus — App Review Sample Data

Sample local data files for reviewing **JJStatus: AI Usage Menu Bar** (macOS, `com.jeje.labs.jjstatus`).

JJStatus reads usage data that AI coding tools (Claude Code, Codex CLI, Antigravity/Gemini) write
to dot-folders in the user's home directory. Review devices normally don't have these tools
installed, so this repository provides **entirely synthetic** sample folders that the app can read.
No real accounts, credentials, or personal data are included.

## Install (one command)

```bash
bash install.sh
```

This copies the sample data into `~/.claude`, `~/.codex`, and `~/.gemini` (merging with any
existing contents) and refreshes the Codex quota snapshot timestamps so the usage windows are
current at review time.

Manual alternative:

```bash
cp -R claude/. ~/.claude/
cp -R codex/.  ~/.codex/
cp -R gemini/. ~/.gemini/
```

## What to check in JJStatus

1. **Codex usage (menu bar + dropdown)** — In JJStatus: `Settings → Accounts → Codex`, choose
   the `~/.codex` folder in the open panel (press `Cmd+Shift+.` to show hidden folders).
   Two sample accounts ("Personal", "Work") appear with 5-hour and weekly usage windows.
   Because the quota snapshot is a static file, rows may show a "stale" marker — this is the
   expected offline behavior; percentages and windows still render.
2. **Usage Insights (token history)** — `Settings → Usage`, grant folder access for Claude and
   Gemini when prompted. The heatmap and per-model breakdown are built from the sample session
   logs (about 45 days of history ending on the day the samples were generated).
3. **Claude / Google live quota** — live quota for Claude and Antigravity (Google) requires
   signing in to the user's own account via OAuth; sample files cannot substitute for those API
   responses. The sign-in flows themselves are fully visible without credentials
   (`Settings → Accounts`).

## Layout

```
claude/  -> ~/.claude   projects/**/*.jsonl            Claude Code session transcripts
codex/   -> ~/.codex    multi-auth/*.json, sessions/   account list, quota snapshot, rollout logs
gemini/  -> ~/.gemini   antigravity/brain/**/*.jsonl   Antigravity conversation transcripts
```

This repository stays available for future reviews. Contact: hello.jeje.labs@gmail.com
