---
name: converse
description: "Toggle voice conversation mode. Use: /converse (toggle on/off), /converse voice (select voice/model)"
allowed-tools: Bash
---

# Conversational Voice Mode

Two modes:
- `/converse` — toggle voice on/off
- `/converse voice` — show voice & model selection with pricing

## Main toggle

```bash
SETTINGS=~/.claude/settings.json

if grep -q '"converse_mode": true' "$SETTINGS" 2>/dev/null; then
  sed -i '' 's/"converse_mode": true/"converse_mode": false/' "$SETTINGS"
  echo "🔇 Conversational mode OFF — back to text only"
else
  if grep -q '"converse_mode"' "$SETTINGS" 2>/dev/null; then
    sed -i '' 's/"converse_mode": false/"converse_mode": true/' "$SETTINGS"
  else
    sed -i '' 's/^{$/{\n  "converse_mode": true,/' "$SETTINGS"
  fi
  echo "🎙️  Conversational mode ON — hold Space to speak, I'll speak back"
  echo "Run /voice to enable microphone, then start talking."
  echo "Tip: /converse voice to change voice or model"
fi
```

## Voice selection

When user runs `/converse voice`, `/converse voices`, or `/converse setup`, show this menu and let them pick:

```bash
echo ""
echo "┌──────────────────────────────────────────────┐"
echo "│         🎙️  Voice & Model Settings            │"
echo "├──────────────────────────────────────────────┤"
echo "│                                              │"
echo "│  MODELS (cost per 1M characters):            │"
echo "│                                              │"
echo "│  · gpt-4o-mini-tts  \$0.60/1M  Best value ✨  │"
echo "│  · tts-1            \$15/1M    Standard       │"
echo "│  · tts-1-hd         \$30/1M    HD quality     │"
echo "│                                              │"
echo "│  VOICES:                                     │"
echo "│                                              │"
echo "│  · marin    warm, natural (recommended) ✨    │"
echo "│  · cedar    clear, articulate                │"
echo "│  · nova     friendly, upbeat                 │"
echo "│  · shimmer  soft, gentle                     │"
echo "│  · alloy    neutral, balanced                │"
echo "│  · echo     warm male                        │"
echo "│  · onyx     deep male                        │"
echo "│  · fable    expressive, British              │"
echo "│  · ash      calm, steady                     │"
echo "│  · coral    conversational                   │"
echo "│  · sage     authoritative                    │"
echo "│  · ballad   melodic (gpt-4o-mini-tts only)   │"
echo "│  · verse    versatile (gpt-4o-mini-tts only)  │"
echo "│                                              │"
CURRENT_VOICE=$(grep "^VOICEMODE_VOICES" ~/.voicemode/voicemode.env 2>/dev/null | cut -d= -f2)
CURRENT_MODEL=$(grep "^VOICEMODE_TTS_MODELS" ~/.voicemode/voicemode.env 2>/dev/null | cut -d= -f2)
echo "│  Current voice: ${CURRENT_VOICE:-marin}"
echo "│  Current model: ${CURRENT_MODEL:-gpt-4o-mini-tts}"
echo "│                                              │"
echo "└──────────────────────────────────────────────┘"
echo ""
echo "Say: 'switch to nova' or 'use tts-1-hd model'"
```

When the user asks to change voice, run:
```bash
uvx --with webrtcvad --with "setuptools<71" voice-mode config set VOICEMODE_VOICES "VOICE_NAME"
```

When the user asks to change model, run:
```bash
uvx --with webrtcvad --with "setuptools<71" voice-mode config set VOICEMODE_TTS_MODELS "MODEL_NAME"
```

Tell the user to restart Claude Code after changing.
