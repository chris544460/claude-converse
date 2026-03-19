# /converse — Voice Conversation Mode for Claude Code

Talk to Claude Code and hear it talk back. Full back-and-forth voice conversation using OpenAI TTS.

## What it does

- `/converse` → enables conversational mode
- You speak (hold Space) → Claude transcribes, processes, and **speaks back**
- You respond → Claude hears you and replies
- Full hands-free conversational loop
- `/converse` again → back to text-only

## Setup (5 minutes)

### 1. Get an OpenAI API key

Go to https://platform.openai.com/api-keys and create a key. Needs $5 minimum credit. TTS costs ~$0.015 per 1000 characters.

### 2. Install dependencies

```bash
brew install portaudio ffmpeg
```

### 3. Add VoiceMode MCP server to Claude Code

```bash
claude mcp add --scope user voicemode -- uvx --refresh --with webrtcvad --with "setuptools<71" voice-mode
```

### 4. Configure VoiceMode

```bash
uvx --with webrtcvad --with "setuptools<71" voice-mode config set OPENAI_API_KEY "YOUR_OPENAI_KEY"
uvx --with webrtcvad --with "setuptools<71" voice-mode config set VOICEMODE_TTS_BASE_URLS "https://api.openai.com/v1"
uvx --with webrtcvad --with "setuptools<71" voice-mode config set VOICEMODE_PREFER_LOCAL "false"
uvx --with webrtcvad --with "setuptools<71" voice-mode config set VOICEMODE_AUDIO_FEEDBACK "true"
```

### 5. Install the /converse skill

```bash
mkdir -p ~/.claude/skills/converse
cp skill/SKILL.md ~/.claude/skills/converse/SKILL.md
```

### 6. Add to settings.json

Add `"converse_mode": false` to your `~/.claude/settings.json`.

### 7. Restart Claude Code

## Usage

```
/converse     ← turn on
/voice        ← enable mic (first time only)
[hold Space]  ← speak
              ← Claude speaks back
[hold Space]  ← respond
              ← ...continues

/converse     ← turn off
```

## How it works

1. `/converse` toggles `converse_mode` in settings.json
2. VoiceMode MCP server handles TTS (OpenAI) and STT (OpenAI Whisper)
3. Claude routes responses through VoiceMode's `converse` tool
4. VoiceMode speaks the response → listens for your reply → sends transcription back

## Change voice

```bash
uvx --with webrtcvad --with "setuptools<71" voice-mode config set VOICEMODE_VOICES "nova"
```

Available: alloy, echo, fable, onyx, nova, shimmer

## Requirements

- macOS
- OpenAI API key
- Claude Code with `/voice` support
- Claude Max, Pro, or Team subscription
