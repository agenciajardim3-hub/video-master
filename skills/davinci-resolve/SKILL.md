---
name: davinci-resolve
description: Transcript-based cutting, timeline assembly, markers, and vlog pacing workflows for DaVinci Resolve using Resolve's scripting API or EDL/FCPXML interchange files.
---

# DaVinci Resolve Transcript & Vlog Pacing

Inspired by [appariciojunior/video-editor-skills](https://github.com/appariciojunior/video-editor-skills).

## When to Use
- The user edits in **DaVinci Resolve** and wants the AI to prepare a rough cut, remove dead air, add chapter/B-roll markers, or import a transcript-driven timeline directly into Resolve.

## Supported Integration Paths

1. **Universal Interchange (Works on Free & Studio — Recommended Default):**
   - Generate a clean **FCPXML (`.fcpxml`)** or **CMX 3600 EDL (`.edl`)** file from the word-timestamped transcript and Edit Decision List.
   - The user imports it into DaVinci Resolve via *File → Import → Timeline...* with zero API setup required.
2. **DaVinci Resolve Python API (Studio / Local Scripting):**
   - When Resolve is running locally with external scripting enabled, use `DaVinciResolveScript` to:
     - Import media clips into the Media Pool;
     - Create a timeline and append subclips based on the approved transcript ranges;
     - Drop color-coded timeline markers (`Blue` = B-roll cue, `Green` = Good take, `Red` = Fix/review).

## Vlog Pacing Guidelines
- Keep talking-head beats tight (`0.1s` pre/post roll around speech).
- Insert a visual pattern interrupt marker (B-roll, zoom, graphic, or angle cut) every `4–8 seconds` for fast-paced vlogs, or `10–15 seconds` for educational YouTube videos.
- Export companion `.srt` subtitles ready to drag onto Resolve's Subtitle Track.

## Mandatory Typography & Caption Quality Gate

Follow the full typography and caption quality gate in `../video-master/SKILL.md` whenever creating, styling or rendering on-screen text. Do not finalize a render with oversized, clipped, overlapping or unvalidated captions. Preserve the user's requested caption behavior and intentional artistic styling.
