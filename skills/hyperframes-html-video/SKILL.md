---
name: hyperframes-html-video
description: Create, preview, and render deterministic MP4 videos using standard HTML, CSS, and JavaScript via HeyGen HyperFrames (npx hyperframes). Lightweight agent-native alternative to Remotion.
---

# HyperFrames (HTML/CSS/JS to MP4)

Integrates [heygen-com/hyperframes](https://github.com/heygen-com/hyperframes) for fast, web-native video generation.

## When to Use
- The user wants a clean, fast programmatic video (product promo, kinetic typography, swiss grid, data chart, UI showcase) using plain **HTML, CSS, and JavaScript** without spinning up a full React/Remotion project.

## CLI Workflow

1. **Initialize a project (on demand):**
   ```bash
   npx hyperframes init <project-dir>
   # Or with a starter template (e.g., kinetic-type):
   npx hyperframes init <project-dir> --example kinetic-type
   ```
2. **Add composable building blocks (optional):**
   ```bash
   npx hyperframes add <block-name>
   ```
3. **Author scenes in HTML/CSS/JS:**
   - Structure scenes cleanly with semantic containers, crisp typography, CSS variables for brand colors, and smooth animation timelines.
   - Match target aspect ratio (`1920x1080` for 16:9, `1080x1920` for 9:16).
4. **Live preview:**
   ```bash
   npx hyperframes preview
   ```
5. **Render to MP4:**
   ```bash
   npx hyperframes render --output output/<name>.mp4
   ```

## Tips
- If the user already has a web page, CSS design system, or SVG assets, HyperFrames is usually the fastest path to turning them into a pixel-perfect `.mp4`.
- Combine with `audio-voice` to add Fish Audio narration and mux with FFmpeg after rendering.

## Mandatory Typography & Caption Quality Gate

Follow the full typography and caption quality gate in `../video-master/SKILL.md` whenever creating, styling or rendering on-screen text. Do not finalize a render with oversized, clipped, overlapping or unvalidated captions. Preserve the user's requested caption behavior and intentional artistic styling.

## Autonomous Execution and Storyboard Motion

Apply the mandatory Autonomous Production & Storyboard Animation rules in `../video-master/SKILL.md`. Execute authorized supported steps directly before requesting manual intervention; preserve required approvals. When handling storyboard scenes, choose meaningful motion appropriate to the shot, not automatic uniform zoom. Disclose actual capabilities, fallback methods and unresolved validation.
