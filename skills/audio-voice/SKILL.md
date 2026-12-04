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

## Mandatory Voice Quality Gate (No Silent Downgrade)

- Use professional, natural neural TTS for generated narration. Default language: Brazilian Portuguese (pt-BR), unless the user requests otherwise. Preserve original recorded speech when editing unless replacement is requested.
- Never silently substitute basic or robotic TTS (e.g. eSpeak, Festival, pyttsx3 or basic OS voices) for professional neural narration.
- If the preferred neural provider fails or is unavailable, check another available professional neural provider, respecting credentials, privacy, and approval requirements for paid calls. Do not assume a provider is accessible.
- If no suitable neural voice is available, stop the narration stage, explain the blocker and ask whether to proceed with a silent/unnarrated version or supply recorded audio. Never present an unapproved low-quality substitute as a completed narrated video.
- Before final rendering, review an actual audio sample for naturalness, pronunciation, prosody, emotion, pacing and artifacts. If listening or equivalent meaningful quality verification is unavailable, disclose this and do not claim the voice passed. Regenerate or seek approval before finalizing unresolved narration.
- A deliberately robotic voice is permitted only when expressly requested as an artistic effect.
- This gate overrides any conflicting fallback or completion instruction in other modules.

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

## Autonomous Execution and Storyboard Motion

Apply the mandatory Autonomous Production & Storyboard Animation rules in `../video-master/SKILL.md`. Execute authorized supported steps directly before requesting manual intervention; preserve required approvals. When handling storyboard scenes, choose meaningful motion appropriate to the shot, not automatic uniform zoom. Disclose actual capabilities, fallback methods and unresolved validation.
