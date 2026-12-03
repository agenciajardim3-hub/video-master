---
name: audio-voice
description: Text-to-speech (TTS), voice cloning, narration generation, and audio cleanup/mastering using Fish Audio (fish-audio-plugin / API) and FFmpeg.
---

# Audio & Voice (Fish Audio + FFmpeg Mastering)

Integrates [fishaudio/fish-audio-plugin](https://github.com/fishaudio/fish-audio-plugin) for AI voice generation/cloning alongside FFmpeg loudness and cleanup workflows.

## When to Use
- Generating voiceovers/narration from a script (TTS).
- Cloning a voice or using an existing Fish Audio voice model.
- Cleaning up recorded audio, normalizing loudness (`-14 LUFS`), or mixing background music with voice ducking.

## Fish Audio Workflow (TTS & Voice Cloning)
1. **Authentication (on demand):**
   - Check for `FISH_API_KEY` in the environment (or `.env`). If missing, ask the user to provide their Fish Audio API key from `fish.audio`. Never hardcode keys in committed files.
2. **Generate Narration:**
   - Send script chunks to `https://api.fish.audio/v1/tts` (using `reference_id` for a specific cloned/library voice, or default voice).
   - For long scripts, split by paragraph/scene so each scene gets its own `.mp3`/`.wav` file for exact video syncing.
   - *Privacy note:* Files uploaded to Fish Audio are retained according to Fish Audio's policy (auto-deleted after 7 days for plugin uploads).

## Audio Post-Processing & Mixing (FFmpeg)
- **Voice cleanup & loudness (`-14 LUFS`):**
  ```bash
  ffmpeg -i voice_raw.wav -af "highpass=f=80,afftdn=nf=-25,loudnorm=I=-14:TP=-1.0:LRA=11" output/voice_master.wav
  ```
- **Background music ducking:**
  - Lower music bed to `-20 dB` to `-24 dB` under speech, or use FFmpeg `sidechaincompress` so music automatically ducks whenever the narrator speaks.

## Deliverables
- `output/audio/<name>_voice.wav` (or `.mp3`)
- `output/audio/<name>_mixed.wav` (if music/SFX mixed)
