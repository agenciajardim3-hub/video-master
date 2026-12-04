---
name: threejs-motion
description: Produce deterministic 3D and 2.5D video scenes using Three.js, procedural assets, WebGL rendering and FFmpeg, optionally integrated with Remotion or HyperFrames. Prefer for economical technology, product, map, abstract and storyboard animations when visually appropriate.
---

# Three.js Motion

## Routing and cost
Use Three.js for procedural 3D objects, particles, maps with licensed geographic assets, product visualization, camera choreography, animated diagrams, layered storyboard images and stylized environments. It is not a general photorealistic image-to-video model: do not promise realistic human motion from a flat image. Use hybrid production when needed. Prefer no paid generation calls when quality can be met locally; account for compute, asset licenses and renderer limitations.

## Production workflow
1. Inspect available Node.js, browser/WebGL context, FFmpeg and hardware. Install only required dependencies with authorization; pin compatible versions of three and any renderer integration. Use official documentation https://threejs.org/docs/ and https://github.com/mrdoob/three.js for version-specific APIs.
2. Translate each shot into scene geometry or licensed GLTF/GLB assets, materials, lighting, camera, animation curves, duration and aspect ratio. Preserve source assets and requested visual identity. Use procedural geometry and reusable assets where practical.
3. Build a deterministic timeline: derive all animation, seeded randomness, shader time and AnimationMixer positions from frame index / fps, not wall clock. Load models, textures and fonts before capture. Set camera aspect and output resolution explicitly (1080x1920, 1080x1080 or 1920x1080 as requested). Use restrained camera choreography, meaningful independent motion, shadows and lighting appropriate to the shot.
4. Render using a verified WebGL-capable browser and frame capture, or a compatible Remotion/Three.js integration such as @remotion/three (check current API and applicable license). HyperFrames may be used only after verifying deterministic WebGL capture support; otherwise render frames separately and composite. Check actual renderer availability; software WebGL may be slow. Start with a small preview and test representative frames; avoid excessive geometry, texture resolution and postprocessing on limited hardware.
5. Encode numbered frames with FFmpeg at the chosen FPS; composite with narration, music, SFX and captions through existing modules. Example for zero-based PNG sequence: ffmpeg -framerate 30 -i frames/%06d.png -c:v libx264 -pix_fmt yuv420p output/scene.mp4. Match actual frame count and naming.
6. Inspect motion and final frames for clipping, flicker, aliasing, visual continuity, pacing and audio sync; verify dimensions, duration and codec with ffprobe. Follow mandatory voice, typography and autonomous production gates in ../video-master/SKILL.md. If WebGL/rendering is unavailable, disclose and use a suitable supported fallback, not a fake completed render.

## Deliverables
Source scene code, asset/license notes, rendered MP4 when supported, and actual render/quality status. Prefer reusable components for repeat videos. Never incur unapproved charges.
