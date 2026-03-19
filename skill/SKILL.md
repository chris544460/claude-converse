---
name: converse
description: Toggle conversational voice mode — speak to Claude, hear responses via ElevenLabs TTS
allowed-tools: Bash
---

# Conversational Voice Mode

Toggle voice conversation on/off. When enabled:
- You speak (hold Space) → Claude transcribes
- Claude responds → auto-spoken via ElevenLabs TTS
- Natural back-and-forth conversation

Run these commands to toggle:

```bash
SETTINGS=~/.claude/settings.json
if grep -q '"converse_mode": true' "$SETTINGS" 2>/dev/null; then
  sed -i '' 's/"converse_mode": true/"converse_mode": false/' "$SETTINGS"
  echo "Conversational mode OFF — back to text only"
else
  if grep -q '"converse_mode"' "$SETTINGS" 2>/dev/null; then
    sed -i '' 's/"converse_mode": false/"converse_mode": true/' "$SETTINGS"
  else
    sed -i '' 's/^{$/{\n  "converse_mode": true,/' "$SETTINGS"
  fi
  echo "Conversational mode ON — hold Space to speak, I will speak back"
  echo "Run /voice to enable microphone, then start talking."
fi
```

After enabling, run `/voice` to activate the microphone. Then just talk naturally.
