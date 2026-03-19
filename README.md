# /converse — Voice Conversation Mode for Claude Code

Talk to Claude Code and hear it talk back. Toggle on/off with `/converse`.

## What it does

- `/converse` → enables voice mode
- You speak (hold Space) → Claude transcribes and responds
- Claude's response is auto-spoken via ElevenLabs TTS
- `/converse` again → back to text-only

## Setup (2 minutes)

### 1. Get an ElevenLabs API key

- Go to https://elevenlabs.io/app/developers/api-keys
- Create a key with "Text to Speech" access
- Free tier works fine

### 2. Install the skill

```bash
mkdir -p ~/.claude/skills/converse
cp skill/SKILL.md ~/.claude/skills/converse/SKILL.md
```

### 3. Install the hook

```bash
mkdir -p ~/.claude/hooks
cp hooks/speak-response.sh ~/.claude/hooks/speak-response.sh
chmod +x ~/.claude/hooks/speak-response.sh
```

Edit `~/.claude/hooks/speak-response.sh` and replace `YOUR_ELEVENLABS_API_KEY` with your key.

### 4. Add the hook to settings

Add this to your `~/.claude/settings.json`:

```json
{
  "converse_mode": false,
  "hooks": {
    "Stop": [
      {
        "matcher": "",
        "hooks": [
          {
            "type": "command",
            "command": "~/.claude/hooks/speak-response.sh"
          }
        ]
      }
    ]
  }
}
```

### 5. Restart Claude Code

```bash
claude
```

### Usage

```
/converse     ← turn on (then /voice to enable mic)
/converse     ← turn off
```

## How it works

- `/converse` skill toggles `converse_mode` in settings.json
- Stop hook fires after every Claude response
- Hook checks if `converse_mode` is true
- If yes, sends response text to ElevenLabs TTS API → plays audio
- If no, does nothing (normal text mode)

## Requirements

- macOS (uses `afplay` for audio playback)
- ElevenLabs account (free tier works)
- Claude Code with `/voice` support

## Customization

Change the voice by editing `VOICE_ID` in `speak-response.sh`. ElevenLabs voice IDs:
- `21m00Tcm4TlvDq8ikWAM` — Rachel (default)
- `EXAVITQu4vr4xnSDxMaL` — Bella
- `MF3mGyEYCl7XYWbV9V6O` — Elli
- `TxGEqnHWrfWFTfGW9XjX` — Josh
- `pNInz6obpgDQGcFmaJgB` — Adam

Full list at https://api.elevenlabs.io/v1/voices
