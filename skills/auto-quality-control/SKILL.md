---
name: auto-quality-control
description: Video Master auto quality control workflow. Use as part of audiovisual production when relevant; obey the orchestrator and free-first provider rules.
---

# auto-quality-control

Before final delivery use ffprobe or equivalent to inspect actual output dimensions, duration, streams, codec, FPS and audio; check decode errors using FFmpeg when available. Sample frames at shot boundaries, longest captions and animation extremes; inspect visual consistency, safe margins, clipping, black/frozen frames (distinguish intentional holds), artifacts and typography. Check audio loudness, clipping, silence, sync and voice naturalness. Compare against brief and shot plan. Classify failures as blocking or cosmetic; repair targeted scenes, rerender and repeat checks with at most two automatic repair rounds unless user approves more. Never claim unperformed checks passed. Do not deliver a known defective render as final; identify remaining limitations and preserve original assets. Record test evidence in a QC report.

Follow ../video-master/SKILL.md and ../ai-provider-routing/SKILL.md. Never claim execution or validation without evidence.
