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

## Mandatory natural color and continuity gate — v1.9.2

Follow the full restrained color correction protocol in ../video-master/SKILL.md. Begin from original colors; inspect metadata and frames before applying corrections, avoid duplicate color transforms and arbitrary global saturation/contrast boosts. Adjust only as needed, preserve natural skin and highlight/shadow detail, match adjacent shots and avoid abrupt grade changes within a shot. Strong creative corrections remain permitted when justified and verified. Compare actual original/processed frames and rendered motion at identical timestamps, including transitions. Reduce or remove any grade that worsens appearance. If inspection unavailable, prefer identity or verified necessary technical conversion and disclose unperformed QC. This overrides generic cinematic filter presets.

## Mandatory image diagnosis and enhancement gate — v1.9.3

Follow the complete protocol in ../video-master/SKILL.md. Inspect actual source images/frames before enhancement; diagnose concrete defects shot by shot. Analysis is mandatory, filters are not. Use targeted incremental reversible corrections and compare before/after at matching timestamps. Preserve natural skin, facial geometry, proportions and textures. Reject excessive color, artificial sharpness, waxy skin, warping, invented detail, flicker and abrupt changes. Revert any treatment that worsens quality. Inspect actual rendered motion and final encoding, record evidence and disclose unperformed checks. This overrides generic enhancement presets and preserves transcript-first, natural color and free-first rules.
