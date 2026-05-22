# claude-chime

A tiny [Claude Code](https://claude.com/claude-code) Stop hook for macOS that plays a random sound from a folder every time Claude finishes a turn. Drop in your own clips — voice barks, chimes, music snippets, whatever — and let Claude announce itself.

Silently no-ops if the sound folder is empty or missing, so it's safe to install before you've added any audio.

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
