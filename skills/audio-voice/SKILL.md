---
name: audio-voice
description: Text-to-speech (TTS), voice cloning, narration generation, and audio cleanup/mastering using ElevenLabs, Fish Audio and FFmpeg.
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

## ElevenLabs — quota-aware neural narration

- Prefer ElevenLabs for professional PT-BR narration when authorized access, available credits, voice quality and usage rights fit the project. The free plan is advertised with 10,000 monthly credits (approximately 10 minutes of speech at standard rates); verify current plan, balance, model costs and terms before each job. Some models may use fewer credits per character.
- Free-plan output is for non-commercial use only and published output requires attribution under current terms. Do not use free-plan narration in ads, client work or other commercial content. For such work, choose an appropriately licensed neural provider or an already authorized commercial plan; never purchase or upgrade without explicit approval.
- Use an official API/SDK or supported authorized UI; check secure environment configuration (ELEVENLABS_API_KEY) or existing authenticated access before asking for assistance. Never expose or commit keys. Consult https://elevenlabs.io/pricing and https://elevenlabs.io/docs/ for current details.
- Estimate script character count and credit use before generation, select a suitable Brazilian Portuguese voice and model, use short samples when needed, cache approved audio per scene and regenerate only defective segments. Track actual usage and avoid duplicate requests. Never exhaust quotas or switch to paid usage silently.
- If unavailable, unsuitable or insufficiently licensed, evaluate MiniMax Speech, Fish Audio or another verified professional neural provider with appropriate usage rights and cost. Never substitute robotic speech. Preserve the mandatory voice quality gate and disclose any unresolved validation.

## Fish Audio Workflow (TTS & Voice Cloning)
1. **Authentication (on demand):**
   - Check for `FISH_API_KEY` in the environment (or `.env`). If missing, inspect other authorized neural providers first; request secure configuration only if necessary. Never hardcode keys in committed files.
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

## MiniMax Speech and universal routing

Evaluate MiniMax Speech through official API documentation at https://platform.minimax.io/ or a verified compatible authorized gateway. Check actual PT-BR voice, model, quota, cost and commercial license before generation; never assume monthly free API credits. Use secure configuration only, and apply `../ai-provider-routing/SKILL.md` to all voice calls. OmniRoute is optional. Free mode forbids unverified costs, including gateway fallback. Preserve the voice quality gate.
