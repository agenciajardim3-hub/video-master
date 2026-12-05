---
name: smart-render
description: Video Master smart render workflow. Use as part of audiovisual production when relevant; obey the orchestrator and free-first provider rules.
---

# smart-render

Probe actual CPU, RAM, available GPU/driver, disk space, Node.js/browser/WebGL and FFmpeg encoders when supported. Choose a compatible renderer for each scene: Three.js for procedural 3D/2.5D, Remotion/HyperFrames for motion graphics where licensed, FFmpeg for assembly; generative video for realistic action where available. Use hardware encoding only after a successful smoke test, otherwise compatible software encoding. Benchmark short low-resolution previews, limit concurrency and texture sizes to available resources, use deterministic frame timing and reuse intermediates. Preserve requested final resolution/aspect/FPS; do not silently downgrade. Check actual output, use H.264/yuv420p MP4 and AAC when appropriate, and preserve source files. Report unavailable runtime or render limitations.

Follow ../video-master/SKILL.md and ../ai-provider-routing/SKILL.md. Never claim execution or validation without evidence.

## CSS motion integration — v1.8

Load ../css-motion-engine/SKILL.md when CSS/HTML/JS motion, kinetic typography, overlays, editorial layouts or 2.5D effects fit the shot. CSS and JSON are optional; choose automatically by visual quality, runtime and verified cost. Use a shared deterministic frame clock, preview and inspect real output, preserve typography and audio quality, and never silently substitute inferior motion. No paid dependencies without approval.
