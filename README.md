# claude-code-hooks

Personal collection of [Claude Code](https://claude.com/claude-code) hooks for macOS.

## `play_random_sound.sh`

Plays a random `.m4a` / `.aac` file from `~/.claude/sounds/` whenever Claude Code finishes a turn (Stop hook). Silently no-ops if the folder is empty or missing.

### Install

```bash
# 1. Drop the script into your Claude hooks folder
cp play_random_sound.sh ~/.claude/hooks/
chmod +x ~/.claude/hooks/play_random_sound.sh

# 2. Create the sounds folder and add your own .m4a / .aac files
mkdir -p ~/.claude/sounds
# (drop your audio files in there)
```

### Wire it up

Add this entry to the `Stop` array in `~/.claude/settings.json`:

```json
{
  "hooks": {
    "Stop": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "~/.claude/hooks/play_random_sound.sh",
            "timeout": 3
          }
        ]
      }
    ]
  }
}
```

### Tweak volume

`afplay -v 0.3` plays at 30%. Edit the `-v` value in the script (range `0.0` – `1.0+`) to taste.

### Add more formats

The script's `find` uses `-iname '*.m4a' -o -iname '*.aac'`. Add `-o -iname '*.mp3'` etc. if you want MP3/WAV/AIFF in the rotation.
