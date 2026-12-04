---
name: remotion-motion
description: Programmatic video creation, motion graphics, data visualizations, and kinetic typography using Remotion (React + TypeScript) combined with professional motion design principles (easing curves, anticipation, choreography).
---

# Remotion Motion Graphics

Combines `remotion-dev/skills`, `haidrrrry/claude-remotion-skill`, and `artemnovitckii/claude-animation-skills`.

## When to Use
- Intros, outros, lower thirds, kinetic typography, SaaS product demos, charts/data-driven videos, or frame-accurate React animations rendered to `.mp4`.

## Core Remotion Rules
1. **Deterministic frame-based animation:** Drive ALL motion from `useCurrentFrame()` and `useVideoConfig()` (`fps`, `width`, `height`, `durationInFrames`). Never rely on CSS `transition`, `setTimeout`, or `requestAnimationFrame` for renderable motion.
2. **Project setup (on demand):**
   - If no Remotion project exists in the workspace, scaffold with `npx create-video@latest` or a minimal `remotion` + `@remotion/cli` setup.
   - Render with `npx remotion render <CompositionId> output/<name>.mp4`.
3. **Composition hygiene:**
   - Wrap sequences in `<Sequence from={...} durationInFrames={...}>`.
   - Use `<Img>` and `<OffthreadVideo>` from `remotion` so assets wait to load before each frame is captured.
   - Keep `interpolate(..., { extrapolateLeft: 'clamp', extrapolateRight: 'clamp' })` clamped by default to avoid runaway values.

## Professional Motion Design Principles (Anti-AI-Slop)
Apply these principles so animations feel crafted by a senior motion designer rather than generic templates:
- **Custom easing & springs:** Avoid linear motion for UI/text. Use `spring({ frame, fps, config: { damping: 14, stiffness: 120, mass: 0.8 } })` for snappy organic entrances, or `Easing.bezier(0.22, 1, 0.36, 1)` (ease-out-expo) for sleek editorial slides.
- **Choreography & stagger:** Stagger related elements by `3–6 frames` (`0.1s–0.2s` at 30fps) instead of animating everything simultaneously.
- **Visual hierarchy:** One focal movement per beat. Contrast bold typography scale with generous whitespace.
- **Subtle secondary motion:** Pair opacity + small translation (`16–32px`) + slight scale (`0.96 → 1.0`) rather than giant zooms or bouncy overshoots everywhere.
- **Sound design hooks:** Leave clean frame markers where whooshes, clicks, or hits should land.

## Mandatory Typography & Caption Quality Gate

Follow the full typography and caption quality gate in `../video-master/SKILL.md` whenever creating, styling or rendering on-screen text. Do not finalize a render with oversized, clipped, overlapping or unvalidated captions. Preserve the user's requested caption behavior and intentional artistic styling.

## Autonomous Execution and Storyboard Motion

Apply the mandatory Autonomous Production & Storyboard Animation rules in `../video-master/SKILL.md`. Execute authorized supported steps directly before requesting manual intervention; preserve required approvals. When handling storyboard scenes, choose meaningful motion appropriate to the shot, not automatic uniform zoom. Disclose actual capabilities, fallback methods and unresolved validation.
