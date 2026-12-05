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
