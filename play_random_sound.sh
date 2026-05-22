#!/bin/bash
# Stop hook: play a random m4a/aac file from ~/.claude/sounds/ when Claude finishes.
# Silently no-ops if the folder is empty or missing.

SOUND_DIR="$HOME/.claude/sounds"

[ -d "$SOUND_DIR" ] || exit 0

# Collect m4a and aac files (case-insensitive), null-delimited for spaces in filenames.
files=()
while IFS= read -r -d '' f; do
  files+=("$f")
done < <(find "$SOUND_DIR" -maxdepth 1 -type f \( -iname '*.m4a' -o -iname '*.aac' \) -print0 2>/dev/null)

count=${#files[@]}
[ "$count" -eq 0 ] && exit 0

# Pick a random index.
idx=$((RANDOM % count))
pick="${files[$idx]}"

# Play in background, detached, so the hook returns immediately.
# -v 0.3 sets playback volume to 30% (afplay accepts 0.0 - 1.0+).
( /usr/bin/afplay -v 0.3 "$pick" >/dev/null 2>&1 & ) &

exit 0
