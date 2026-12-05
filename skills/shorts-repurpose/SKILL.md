---
name: shorts-repurpose
description: Transforms long-form videos (podcasts, lectures, livestreams, interviews) into vertical 9:16 Shorts, Reels, and TikToks with hook selection, auto-reframing, and dynamic word-highlighted captions.
---

# Shorts Repurpose (Long-Form to 9:16)

Inspired by `Lemo Opuscar` and vertical clipping workflows.

## When to Use
- Turning a 10–120 min video into 1–10 high-retention vertical `9:16` (`1080x1920`) clips.
- Auto-reframing `16:9` speakers into `9:16` with face/speaker centering.

## Standard Pipeline

1. **Transcript & Hook Mining:**
   - Transcribe the long video with word-level timestamps.
   - Identify candidate segments (`30s–75s` each) that have:
     - A strong opening hook (first 3 seconds: bold claim, question, contrarian take, or clear promise).
     - A self-contained insight or story arc with a clean payoff.
   - Present the top candidate clips (title, hook, timestamps, duration) so the user can approve or pick which ones to render.
2. **Vertical Reframing (`16:9` → `9:16`):**
   - **Single speaker:** Crop to `9:16` centered on the speaker's face (using OpenCV/MediaPipe face tracking or smoothed crop coordinates so the frame doesn't jitter).
   - **Two speakers / Podcast split:** Either active-speaker switching or top/bottom split-screen (`1080x960` each).
   - **Screen share + webcam:** Place webcam in top 35% and cropped/zoomed screen highlight in bottom 65%.
3. **Dynamic Captions:**
   - Generate `.ass` subtitles with word-by-word highlight (karaoke/active-word color pop), positioned in the safe zone (lower-middle, avoiding TikTok/Reels UI buttons at the bottom 20% and right edge).
4. **Polish & Export:**
   - Normalize audio to `-14 LUFS`.
   - Export `1080x1920`, `H.264` (`yuv420p`), `30fps` or `60fps`, matching source framerate.

## Deliverables
- `output/shorts/clip_01_<slug>.mp4` (+ `.srt`)
- `output/shorts/clips_summary.md` (titles, hooks, suggested descriptions/hashtags)

## Mandatory Typography & Caption Quality Gate

Follow the full typography and caption quality gate in `../video-master/SKILL.md` whenever creating, styling or rendering on-screen text. Do not finalize a render with oversized, clipped, overlapping or unvalidated captions. Preserve the user's requested caption behavior and intentional artistic styling.

## Mandatory uploaded-video gate — v1.9.1

Follow the complete source-video editorial protocol in ../video-master/SKILL.md before editing uploaded video. Transcribe actual speech with timestamps and analyze source frames before selecting visuals. Link each insert to the spoken idea and preserve source meaning, voice and important on-screen content. Premium visual design is mandatory for creative edits. Preserve source display ratio/orientation by default; requested conversion requires shot-aware proportional recomposition, never stretching, blind cropping or unrelated replacement. Inspect actual rendered output and repair defects before delivery. If transcription or validation is unavailable, disclose the blocker rather than fabricate or claim a pass. Respect narrowly requested edits, original assets, privacy and free-first cost policy.

## Mandatory natural color and continuity gate — v1.9.2

Follow the full restrained color correction protocol in ../video-master/SKILL.md. Begin from original colors; inspect metadata and frames before applying corrections, avoid duplicate color transforms and arbitrary global saturation/contrast boosts. Adjust only as needed, preserve natural skin and highlight/shadow detail, match adjacent shots and avoid abrupt grade changes within a shot. Strong creative corrections remain permitted when justified and verified. Compare actual original/processed frames and rendered motion at identical timestamps, including transitions. Reduce or remove any grade that worsens appearance. If inspection unavailable, prefer identity or verified necessary technical conversion and disclose unperformed QC. This overrides generic cinematic filter presets.

## Mandatory image diagnosis and enhancement gate — v1.9.3

Follow the complete protocol in ../video-master/SKILL.md. Inspect actual source images/frames before enhancement; diagnose concrete defects shot by shot. Analysis is mandatory, filters are not. Use targeted incremental reversible corrections and compare before/after at matching timestamps. Preserve natural skin, facial geometry, proportions and textures. Reject excessive color, artificial sharpness, waxy skin, warping, invented detail, flicker and abrupt changes. Revert any treatment that worsens quality. Inspect actual rendered motion and final encoding, record evidence and disclose unperformed checks. This overrides generic enhancement presets and preserves transcript-first, natural color and free-first rules.
