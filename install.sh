#!/bin/bash
# Installs JJStatus review sample data into the home directory and refreshes
# the Codex quota snapshot so usage windows are current at review time.
set -euo pipefail
cd "$(dirname "$0")"

cp -R claude/. "$HOME/.claude/" 2>/dev/null || { mkdir -p "$HOME/.claude" && cp -R claude/. "$HOME/.claude/"; }
cp -R codex/.  "$HOME/.codex/"  2>/dev/null || { mkdir -p "$HOME/.codex"  && cp -R codex/.  "$HOME/.codex/"; }
cp -R gemini/. "$HOME/.gemini/" 2>/dev/null || { mkdir -p "$HOME/.gemini" && cp -R gemini/. "$HOME/.gemini/"; }

python3 - "$HOME/.codex/multi-auth/quota-cache.json" <<'PY'
import json, sys, time
path = sys.argv[1]
now_ms = int(time.time() * 1000)
data = json.load(open(path))
for entry in data.get("byAccountId", {}).values():
    entry["updatedAt"] = now_ms
    if "primary" in entry:
        entry["primary"]["resetAtMs"] = now_ms + int(2.7 * 3600 * 1000)
    if "secondary" in entry:
        entry["secondary"]["resetAtMs"] = now_ms + int(3.3 * 24 * 3600 * 1000)
json.dump(data, open(path, "w"), indent=2)
print("quota snapshot refreshed:", path)
PY

echo "Done. Sample data installed to ~/.claude, ~/.codex, ~/.gemini"
