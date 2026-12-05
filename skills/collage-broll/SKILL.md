---
name: collage-broll
description: Create animated digital collage and paper-cutout B-roll clips from static images, screenshots, headlines, or tweets. Ideal for documentary, YouTube essay, and high-retention Reels B-roll.
---

# Collage B-Roll (Digital Cutout & Paper Motion)

Inspired by [pyang5166/gbro-collage-broll](https://github.com/pyang5166/gbro-collage-broll).

## When to Use
- User has static images, screenshots, articles, tweets, or product photos and wants dynamic animated B-roll instead of boring static slides.

## Aesthetic & Motion Recipe
1. **Asset Preparation:**
   - Collect input images/screenshots.
   - Apply subtle torn-paper / cutout edges, drop shadows (`box-shadow` / alpha shadow), slight organic tilt (`-3deg` to `+3deg`), and optional paper-grain or halftone background texture.
2. **Stop-Motion / Tactile Feel:**
   - Use stepped posterized time (`8–12 fps` feel on texture/wiggle) layered over smooth `30fps` camera pans/zooms for an authentic handmade collage look.
   - Animate elements entering with quick snap-in scales, slide-ins from off-screen, or highlighter-marker sweeps over key text phrases.
3. **Render Engine Selection:**
   - Use **Remotion** (`../remotion-motion/SKILL.md`) or **HyperFrames** (`../hyperframes-html-video/SKILL.md`) to compose HTML/CSS/SVG layers with crisp shadows and typography, then render to `.mp4` (or `.mov` with alpha if overlaying on A-roll).
   - For quick lightweight jobs, Python (Pillow + MoviePy/FFmpeg) can also composite layered cutouts.

## Deliverables
- `output/broll/<scene_name>.mp4` (matching the main project's resolution and FPS)

## Mandatory Typography & Caption Quality Gate

Follow the full typography and caption quality gate in `../video-master/SKILL.md` whenever creating, styling or rendering on-screen text. Do not finalize a render with oversized, clipped, overlapping or unvalidated captions. Preserve the user's requested caption behavior and intentional artistic styling.

## Autonomous Execution and Storyboard Motion

Apply the mandatory Autonomous Production & Storyboard Animation rules in `../video-master/SKILL.md`. Execute authorized supported steps directly before requesting manual intervention; preserve required approvals. When handling storyboard scenes, choose meaningful motion appropriate to the shot, not automatic uniform zoom. Disclose actual capabilities, fallback methods and unresolved validation.

## Mandatory uploaded-video gate — v1.9.1

Follow the complete source-video editorial protocol in ../video-master/SKILL.md before editing uploaded video. Transcribe actual speech with timestamps and analyze source frames before selecting visuals. Link each insert to the spoken idea and preserve source meaning, voice and important on-screen content. Premium visual design is mandatory for creative edits. Preserve source display ratio/orientation by default; requested conversion requires shot-aware proportional recomposition, never stretching, blind cropping or unrelated replacement. Inspect actual rendered output and repair defects before delivery. If transcription or validation is unavailable, disclose the blocker rather than fabricate or claim a pass. Respect narrowly requested edits, original assets, privacy and free-first cost policy.

## Mandatory natural color and continuity gate — v1.9.2

Follow the full restrained color correction protocol in ../video-master/SKILL.md. Begin from original colors; inspect metadata and frames before applying corrections, avoid duplicate color transforms and arbitrary global saturation/contrast boosts. Adjust only as needed, preserve natural skin and highlight/shadow detail, match adjacent shots and avoid abrupt grade changes within a shot. Strong creative corrections remain permitted when justified and verified. Compare actual original/processed frames and rendered motion at identical timestamps, including transitions. Reduce or remove any grade that worsens appearance. If inspection unavailable, prefer identity or verified necessary technical conversion and disclose unperformed QC. This overrides generic cinematic filter presets.

## Mandatory image diagnosis and enhancement gate — v1.9.3

Follow the complete protocol in ../video-master/SKILL.md. Inspect actual source images/frames before enhancement; diagnose concrete defects shot by shot. Analysis is mandatory, filters are not. Use targeted incremental reversible corrections and compare before/after at matching timestamps. Preserve natural skin, facial geometry, proportions and textures. Reject excessive color, artificial sharpness, waxy skin, warping, invented detail, flicker and abrupt changes. Revert any treatment that worsens quality. Inspect actual rendered motion and final encoding, record evidence and disclose unperformed checks. This overrides generic enhancement presets and preserves transcript-first, natural color and free-first rules.
