---
name: css-motion-engine
description: Optional premium HTML/CSS/JavaScript motion design with deterministic frame rendering, GSAP when available, and hybrid audiovisual integration.
---

# CSS Motion Engine

## Routing and cost
Use CSS for editorial motion graphics, kinetic typography, animated interfaces, infographics, product layouts, layered backgrounds, transitions and stylized 2.5D when appropriate. CSS is optional, never mandatory. Default automatic routing; respect explicit creative mode and independent free-first cost policy. Do not substitute CSS for realistic human motion or organic action when unsuitable. No paid calls, paid plugins or licenses without approval. Verify tool availability and applicable licenses; no claim of free infrastructure.

## Motion and art direction
Build a scene-specific visual concept with hierarchy, measured typography, palette, contrast, texture, lighting and meaningful motion. Use CSS transforms, keyframes, custom properties, gradients, clip-path, masks, filters, perspective, transform-style and SVG. Use GSAP for complex timelines only where available and licensed; native Web Animations API or deterministic JS interpolation are alternatives. Prefer transform and opacity for efficient motion; benchmark expensive blur, shadows, filters and particles. Use camera-like movement, depth-separated layers, controlled parallax, motivated reveals and elegant transitions; never stack effects indiscriminately. Avoid slide-deck aesthetics, repetitive zooms, giant captions, gratuitous neon and distracting motion. Respect original assets, visual consistency, safe areas and requested 9:16, 1:1 or 16:9 dimensions.

## Deterministic rendering
Use the timeline director's integer frame index, fps and exact dimensions. Build isolated local HTML/CSS/JS scenes with a single renderAt(timeSeconds) entry point or equivalent. Do not rely on wall-clock timers, real-time playback or screenshot sleeps for animation state. Pause native CSS/Web Animations and explicitly set currentTime, or use paused GSAP timelines and seek to timeSeconds; ensure delayed/repeated animations and transitions are deterministic. Seed randomness; disable unrelated animations; drive video/Canvas/Three.js layers from the same timeline. Wait for fonts and image decoding, verify assets and viewport, and capture exact frames via Playwright or supported browser renderer. Use numbered frames and FFmpeg to encode at target fps, H.264/yuv420p and AAC where appropriate. Verify frame count, duration, dimensions and audio sync. For Remotion, use frame-derived values and compatible browser capture rather than independent clocks; for HyperFrames, use its verified timeline API. Test first/middle/last frames and short motion preview before full render. Limit concurrency and memory, cache static layers, and fall back to supported renderer only without silent quality downgrade.

## JSON and hybrid integration
JSON is optional. When used, validate declarative layer IDs, transforms, styles, effect preset names, timing and asset references; map to allowlisted components. Never eval arbitrary JS, interpolate untrusted HTML/CSS, load arbitrary remote URLs, or allow file traversal. Use local authorized assets and escape user text. Combine CSS foreground overlays, Three.js scenes, SVG graphics and verified generative video using a common master timeline; retain source HTML/CSS/JS and JSON when used. Keep private assets and credentials out of public repositories.

## Reusable effect catalog (design recipes)
- Kinetic type: staggered line reveal, mask wipe, subtle tracking, restrained emphasis; measure text and hold long enough to read.
- Cinematic depth: layered foreground/midground/background, perspective, soft shadow, controlled lighting and seeded particles.
- Editorial: grid-based cards, animated chart values, image masks, clean lower thirds.
- Tech: orbital nodes, circuit paths, glass panels with readable contrast, data flows and subtle ambient gradients.
- Transitions: motivated match cut, masked reveal, directional wipe and crossfade, bounded to the timeline.
Recipes are instructions, not preinstalled executable presets; implement/test before claiming availability.

## QC and delivery
Inspect representative actual frames and motion preview; check layout bounds, mobile readability, clipping, contrast, flicker, dropped frames, transitions and audio synchronization. Repair targeted defects within budget and re-render. Deliver actual PNG/MP4 only when produced, plus source and validation report where supported. Follow zero-configuration, hybrid-scene-router, procedural-visual-engine, timeline-director, animation-library, smart-render, cost-controller and auto-quality-control. Disclose unavailable tools or unperformed tests.
