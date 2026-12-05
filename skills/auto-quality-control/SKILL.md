---
name: auto-quality-control
description: Video Master auto quality control workflow. Use as part of audiovisual production when relevant; obey the orchestrator and free-first provider rules.
---

# auto-quality-control

Before final delivery use ffprobe or equivalent to inspect actual output dimensions, duration, streams, codec, FPS and audio; check decode errors using FFmpeg when available. Sample frames at shot boundaries, longest captions and animation extremes; inspect visual consistency, safe margins, clipping, black/frozen frames (distinguish intentional holds), artifacts and typography. Check audio loudness, clipping, silence, sync and voice naturalness. Compare against brief and shot plan. Classify failures as blocking or cosmetic; repair targeted scenes, rerender and repeat checks with at most two automatic repair rounds unless user approves more. Never claim unperformed checks passed. Do not deliver a known defective render as final; identify remaining limitations and preserve original assets. Record test evidence in a QC report.

Follow ../video-master/SKILL.md and ../ai-provider-routing/SKILL.md. Never claim execution or validation without evidence.

## v1.9 advanced visual engines

Use Manim for scientific/math explanations; Blender Python for cinematic 3D; Motion Canvas for timeline motion graphics; PixiJS for sprite compositing; GLSL for shader effects; Rive for compatible vector/state animations; p5.js for seeded generative art; D3.js for verified data visualization; MapLibre for geographic animations with licensed tiles; OpenCV for video analysis and processing; MediaPipe for consented landmark tracking. Select only suitable available engines, verify dependencies and licenses, smoke-test and use a shared frame clock where relevant. No mandatory installation, paid calls or silent quality downgrade.

Modules: ../manim-motion/SKILL.md, ../blender-python/SKILL.md, ../motion-canvas/SKILL.md, ../pixijs-motion/SKILL.md, ../glsl-shaders/SKILL.md, ../rive-motion/SKILL.md, ../p5-generative/SKILL.md, ../d3-data-motion/SKILL.md, ../maplibre-motion/SKILL.md, ../opencv-video/SKILL.md, ../mediapipe-tracking/SKILL.md. Load only relevant modules. Preserve original assets, free-first cost controls, privacy and final quality gates. These are agent workflows, not evidence of installed or tested runtimes.

## Mandatory uploaded-video gate — v1.9.1

Follow the complete source-video editorial protocol in ../video-master/SKILL.md before editing uploaded video. Transcribe actual speech with timestamps and analyze source frames before selecting visuals. Link each insert to the spoken idea and preserve source meaning, voice and important on-screen content. Premium visual design is mandatory for creative edits. Preserve source display ratio/orientation by default; requested conversion requires shot-aware proportional recomposition, never stretching, blind cropping or unrelated replacement. Inspect actual rendered output and repair defects before delivery. If transcription or validation is unavailable, disclose the blocker rather than fabricate or claim a pass. Respect narrowly requested edits, original assets, privacy and free-first cost policy.

## Mandatory natural color and continuity gate — v1.9.2

Follow the full restrained color correction protocol in ../video-master/SKILL.md. Begin from original colors; inspect metadata and frames before applying corrections, avoid duplicate color transforms and arbitrary global saturation/contrast boosts. Adjust only as needed, preserve natural skin and highlight/shadow detail, match adjacent shots and avoid abrupt grade changes within a shot. Strong creative corrections remain permitted when justified and verified. Compare actual original/processed frames and rendered motion at identical timestamps, including transitions. Reduce or remove any grade that worsens appearance. If inspection unavailable, prefer identity or verified necessary technical conversion and disclose unperformed QC. This overrides generic cinematic filter presets.

## Mandatory image diagnosis and enhancement gate — v1.9.3

Follow the complete protocol in ../video-master/SKILL.md. Inspect actual source images/frames before enhancement; diagnose concrete defects shot by shot. Analysis is mandatory, filters are not. Use targeted incremental reversible corrections and compare before/after at matching timestamps. Preserve natural skin, facial geometry, proportions and textures. Reject excessive color, artificial sharpness, waxy skin, warping, invented detail, flicker and abrupt changes. Revert any treatment that worsens quality. Inspect actual rendered motion and final encoding, record evidence and disclose unperformed checks. This overrides generic enhancement presets and preserves transcript-first, natural color and free-first rules.
