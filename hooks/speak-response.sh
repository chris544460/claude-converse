#!/bin/bash
# Auto-speak Claude's response via ElevenLabs TTS when converse_mode is on
# Called by the Stop hook after each Claude Code response

# Only run if converse mode is enabled
if ! grep -q '"converse_mode": true' ~/.claude/settings.json 2>/dev/null; then
  exit 0
fi

# Get response text
TEXT="${CLAUDE_RESPONSE:-$(cat)}"

# Truncate to 500 chars (keeps TTS snappy, saves API credits)
TEXT=$(echo "$TEXT" | head -c 500)

# Skip if empty or just code blocks
if [ -z "$TEXT" ] || echo "$TEXT" | grep -qE '^\s*```'; then
  exit 0
fi

# ── Configuration ──
# Replace with your ElevenLabs API key
ELEVEN_KEY="YOUR_ELEVENLABS_API_KEY"
# Voice ID — see README for options
VOICE_ID="21m00Tcm4TlvDq8ikWAM"

# Call ElevenLabs TTS API
curl -s "https://api.elevenlabs.io/v1/text-to-speech/$VOICE_ID" \
  -H "xi-api-key: $ELEVEN_KEY" \
  -H "Content-Type: application/json" \
  -d "{\"text\": $(echo "$TEXT" | python3 -c 'import json,sys; print(json.dumps(sys.stdin.read()))'), \"model_id\": \"eleven_monolingual_v1\"}" \
  --output /tmp/claude-tts-response.mp3 2>/dev/null

# Play audio (non-blocking)
afplay /tmp/claude-tts-response.mp3 2>/dev/null &
