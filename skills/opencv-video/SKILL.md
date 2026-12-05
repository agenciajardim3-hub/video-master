---
name: opencv-video
description: Optional OpenCV workflow for Video Master audiovisual production.
---

# OpenCV

Use for video analysis, scene-change detection, stabilization, optical flow, object tracking, masks and technical QC. Probe installed build and codecs, retain frame timestamps and source FPS, handle BGR/RGB and color range correctly. Validate tracking confidence, drift, false detections and representative frames; never silently crop or modify original media. Preserve source and avoid unsupported identity inference. Use FFmpeg for final audio-aware encoding when appropriate.

## Integration and gates
Use automatically only when suitable; never require the user to install every engine. Follow ../video-master/SKILL.md, ../hybrid-scene-router/SKILL.md, ../smart-render/SKILL.md, ../timeline-director/SKILL.md, ../cost-controller/SKILL.md and ../auto-quality-control/SKILL.md. Verify dependencies, current official documentation, licenses and actual incremental costs before execution. No paid calls or unauthorized installations. JSON and OmniRoute remain optional. Use deterministic rendering where applicable, cache authorized assets, inspect actual output and disclose unavailable tools or unperformed tests. Preserve source files and do not claim rendered media without evidence.

Official documentation reference: https://docs.opencv.org/

## Mandatory natural color and continuity gate — v1.9.2

Follow the full restrained color correction protocol in ../video-master/SKILL.md. Begin from original colors; inspect metadata and frames before applying corrections, avoid duplicate color transforms and arbitrary global saturation/contrast boosts. Adjust only as needed, preserve natural skin and highlight/shadow detail, match adjacent shots and avoid abrupt grade changes within a shot. Strong creative corrections remain permitted when justified and verified. Compare actual original/processed frames and rendered motion at identical timestamps, including transitions. Reduce or remove any grade that worsens appearance. If inspection unavailable, prefer identity or verified necessary technical conversion and disclose unperformed QC. This overrides generic cinematic filter presets.

## Mandatory image diagnosis and enhancement gate — v1.9.3

Follow the complete protocol in ../video-master/SKILL.md. Inspect actual source images/frames before enhancement; diagnose concrete defects shot by shot. Analysis is mandatory, filters are not. Use targeted incremental reversible corrections and compare before/after at matching timestamps. Preserve natural skin, facial geometry, proportions and textures. Reject excessive color, artificial sharpness, waxy skin, warping, invented detail, flicker and abrupt changes. Revert any treatment that worsens quality. Inspect actual rendered motion and final encoding, record evidence and disclose unperformed checks. This overrides generic enhancement presets and preserves transcript-first, natural color and free-first rules.
