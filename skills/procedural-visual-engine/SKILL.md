---
name: procedural-visual-engine
description: Generate reusable images and animated scenes from structured JSON using SVG, Canvas, HTML/CSS, Fabric.js, Konva, Three.js and Lottie, minimizing paid image generation.
---

# Procedural Visual Engine

## Routing
Prefer procedural visuals for typography, diagrams, charts, maps with licensed data, UI mockups, advertising layouts, geometric illustration, particles and 3D scenes when quality matches the brief. Use generative imagery for photographic realism or complex organic subjects when necessary. JSON is a scene description, not an image generator by itself. Structured prompts to image APIs do not guarantee lower pricing.

## Scene specification
Use a versioned declarative JSON scene with canvas width/height, background, palette, assets, ordered layers, transforms, timing and output settings. Each layer has a unique ID, supported type, bounds, opacity and optional animation keyframes. Validate types, finite coordinates, dimensions, references and time ranges before rendering. Keep text as editable text; use actual font metrics and the mandatory typography gate. Never evaluate arbitrary code embedded in JSON or allow untrusted remote assets, scripts or filesystem traversal. Use authorized local assets and record provenance/licensing. Example:
```json
{
  "version": 1,
  "canvas": {"width": 1080, "height": 1920, "background": "#101828"},
  "layers": [
    {"id":"panel","type":"rect","x":80,"y":500,"width":920,"height":340,"fill":"#25364D","radius":24},
    {"id":"headline","type":"text","x":120,"y":560,"width":840,"text":"O futuro da IA","fontSize":72,"fill":"#FFFFFF"}
  ],
  "output":{"format":"png"}
}
```
This is a Video Master scene convention, not a native schema shared by all renderers. Adapt validated fields to the chosen engine. Keep source JSON alongside output.

## Engine selection and execution
- SVG: deterministic vector diagrams, icons, charts and clean layouts. Escape text, sanitize SVG and avoid external script references.
- HTML/CSS + Playwright: responsive editorial layouts and complex typography; render at exact output dimensions, wait for fonts/assets, capture screenshots without browser chrome.
- Canvas/Fabric.js/Konva: layered graphics, editable advertising compositions and raster export; use supported serialization APIs, not arbitrary imported object execution.
- Three.js: procedural 3D, camera movement, 2.5D and depth; load ../threejs-motion/SKILL.md and verify WebGL.
- Lottie: use valid Bodymovin/Lottie-compatible JSON for vector motion where supported; verify renderer features and asset licenses.
- For video, animate layer properties deterministically by frame index/FPS and export numbered frames or use compatible Remotion/HyperFrames. Assemble with FFmpeg. No repetitive zoom-only substitution for requested meaningful motion.
- Probe runtime availability first; install only needed authorized dependencies. Prefer free/local engines under cost-controller. Cache reusable layers and approved assets. No paid API calls without approval.

## Quality and deliverables
Validate JSON, render a preview, inspect actual bounds, readability, safe areas, colors, assets and representative animation frames. Repair defects and re-render. Export source JSON plus actual PNG/SVG or MP4 when supported, with dimensions, engine, asset provenance and validation status. Do not claim an image or video was rendered if only JSON was produced. Follow ../video-master/SKILL.md, ../smart-render/SKILL.md, ../asset-cache/SKILL.md and ../auto-quality-control/SKILL.md. OmniRoute is optional; no technical setup questionnaire by default.

## v1.7 optional video routing

Procedural JSON is optional, never mandatory. Load ../hybrid-scene-router/SKILL.md before selecting a scene engine. Prefer procedural only when matching intended quality; do not substitute it for realistic action when unsuitable. For timelines and batch output consult ../json-video-engine/SKILL.md and ../batch-video-generator/SKILL.md.

## CSS motion integration — v1.8

Load ../css-motion-engine/SKILL.md when CSS/HTML/JS motion, kinetic typography, overlays, editorial layouts or 2.5D effects fit the shot. CSS and JSON are optional; choose automatically by visual quality, runtime and verified cost. Use a shared deterministic frame clock, preview and inspect real output, preserve typography and audio quality, and never silently substitute inferior motion. No paid dependencies without approval.
