---
name: viral-clone-dsl
description: Deconstruct reference viral videos into editable code-based workflows, perform word-anchored editing, and generate batch content variants (swapping hooks, subjects, or languages) using Hypit DSL.
---

# Viral Clone & Word-Anchored Editing (Hypit DSL)

Integrates [hypit-ai/hypit](https://github.com/hypit-ai/hypit) concepts and CLI workflow.

## When to Use
- User drops a reference video (e.g., a viral Reel/TikTok/ad) and wants to replicate its exact pacing, A-roll/B-roll rhythm, caption styling, and visual beats with their own script/assets.
- User wants **word-anchored editing** (attaching B-roll, SFX, zoom, or text popups to specific spoken words instead of brittle timestamps).
- User wants **batch variants** (e.g., 5 different hooks or 3 languages from one master video template).

## Workflow

1. **Upstream CLI / Skill Setup (on demand):**
   - If the user wants the full Hypit runtime locally, guide them to install via `npx skills add hypit-ai/hypit -g` or follow the `hypit-ai/hypit` setup.
   - *License note:* Remind the user if they plan to build a commercial multi-tenant SaaS on top of Hypit that `hypit-ai/hypit` uses a modified Apache 2.0 license with multi-tenant/resale restrictions.
2. **Deconstruct Reference Video:**
   - Extract transcript, scene cuts, B-roll intervals, caption placement/style, and pacing cadence (average shot length in seconds).
   - Represent the blueprint as a structured JSON/DSL template where every visual event is anchored to a **word/phrase token** rather than hardcoded timestamps.
3. **Swap & Generate Variants:**
   - Replace script/hooks, voiceover (via `audio-voice`), or B-roll assets (via `collage-broll` / stock / user clips).
   - Re-align all anchored visual events to the new word timestamps automatically.
   - Render variants in parallel to `output/variants/variant_01.mp4`, etc.

## Mandatory Typography & Caption Quality Gate

Follow the full typography and caption quality gate in `../video-master/SKILL.md` whenever creating, styling or rendering on-screen text. Do not finalize a render with oversized, clipped, overlapping or unvalidated captions. Preserve the user's requested caption behavior and intentional artistic styling.
