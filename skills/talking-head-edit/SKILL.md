---
name: talking-head-edit
description: First-pass and full editing for talking-head videos, podcasts, vlogs, and lessons. Removes long pauses, filler words (uh/um), and retakes; applies subtle dynamic zooms; normalizes audio to -14 LUFS; and generates synchronized SRT/ASS subtitles.
---

# Talking-Head Edit

Consolidates best practices from `video-edit-skill`, `OneTake`, `agent-video-editor`, and `Ultimate-Video-Editing-Skills` into a deterministic, non-destructive editing pipeline.

## When to Use
- Raw talking-head footage, vlogs, tutorials, podcasts, or phone clips dropped into a folder.
- User wants a clean first-pass cut, jump-cut pacing, loudness normalization, and subtitles.

## Standard Pipeline

1. **Inspect media (`ffprobe`):**
   - Check resolution, FPS, audio sample rate, channels, and duration.
   - Confirm target format: horizontal `16:9` (YouTube/lessons) or vertical `9:16` (Reels/Shorts).
2. **Transcribe with word-level timestamps:**
   - Use Whisper (`faster-whisper`, `whisper.cpp`, or OpenAI Whisper API) to produce a word-timestamped JSON transcript.
3. **Build the Edit Decision List (EDL):**
   - **Silence removal:** Cut pauses longer than `0.35s–0.5s` (keep `0.08s–0.12s` breath padding so cuts feel natural, not robotic).
   - **Filler & retake removal:** Flag repeated false starts (retakes) and isolated filler words (`uh`, `um`, `ééé`, `tipo` when standalone) for removal. Show a brief summary of proposed cuts if the video is > 5 min.
   - **Dynamic punch-in zooms (OneTake style):** Alternate subtle `1.00x` ↔ `1.08x–1.12x` scale on major sentence/topic transitions to hide jump cuts.
4. **Audio Mastering (`-14 LUFS`):**
   - Apply high-pass filter (`80Hz`), light compression/de-essing if needed, and two-pass `loudnorm` targeting `-14 LUFS` / `-1.0 dBTP` (YouTube/Reels standard):
     ```bash
     ffmpeg -i input.mp4 -af "highpass=f=80,loudnorm=I=-14:TP=-1.0:LRA=11" ...
     ```
5. **Subtitles (`.srt` / burned-in `.ass`):**
   - Generate clean `.srt` with max 35–42 chars per line (16:9) or 18–24 chars per line (9:16).
   - Only burn subtitles into the video if requested; always save the `.srt` alongside the output.

## Deliverables
- `output/<name>_edited.mp4`
- `output/<name>.srt`
- `output/<name>_edl.json` (so the user can tweak cuts without re-transcribing)

## Mandatory Typography & Caption Quality Gate

Follow the full typography and caption quality gate in `../video-master/SKILL.md` whenever creating, styling or rendering on-screen text. Do not finalize a render with oversized, clipped, overlapping or unvalidated captions. Preserve the user's requested caption behavior and intentional artistic styling.

## Mandatory uploaded-video gate — v1.9.1

Follow the complete source-video editorial protocol in ../video-master/SKILL.md before editing uploaded video. Transcribe actual speech with timestamps and analyze source frames before selecting visuals. Link each insert to the spoken idea and preserve source meaning, voice and important on-screen content. Premium visual design is mandatory for creative edits. Preserve source display ratio/orientation by default; requested conversion requires shot-aware proportional recomposition, never stretching, blind cropping or unrelated replacement. Inspect actual rendered output and repair defects before delivery. If transcription or validation is unavailable, disclose the blocker rather than fabricate or claim a pass. Respect narrowly requested edits, original assets, privacy and free-first cost policy.

## Mandatory natural color and continuity gate — v1.9.2

Follow the full restrained color correction protocol in ../video-master/SKILL.md. Begin from original colors; inspect metadata and frames before applying corrections, avoid duplicate color transforms and arbitrary global saturation/contrast boosts. Adjust only as needed, preserve natural skin and highlight/shadow detail, match adjacent shots and avoid abrupt grade changes within a shot. Strong creative corrections remain permitted when justified and verified. Compare actual original/processed frames and rendered motion at identical timestamps, including transitions. Reduce or remove any grade that worsens appearance. If inspection unavailable, prefer identity or verified necessary technical conversion and disclose unperformed QC. This overrides generic cinematic filter presets.

## Mandatory image diagnosis and enhancement gate — v1.9.3

Follow the complete protocol in ../video-master/SKILL.md. Inspect actual source images/frames before enhancement; diagnose concrete defects shot by shot. Analysis is mandatory, filters are not. Use targeted incremental reversible corrections and compare before/after at matching timestamps. Preserve natural skin, facial geometry, proportions and textures. Reject excessive color, artificial sharpness, waxy skin, warping, invented detail, flicker and abrupt changes. Revert any treatment that worsens quality. Inspect actual rendered motion and final encoding, record evidence and disclose unperformed checks. This overrides generic enhancement presets and preserves transcript-first, natural color and free-first rules.
