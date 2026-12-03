---
name: skill-importer
description: Import new video/audio skills from GitHub repositories or author brand-new modules from scratch, then automatically register them into the Video Master orchestrator, plugin.json, README.md, and SOURCES.md.
---

# Skill Importer (Expand Video Master)

Use this meta-skill whenever the user wants to **add a new GitHub skill/repo** or **create a new custom module** inside `video-master`.

## Workflow: Importing from a GitHub URL

1. **Inspect the source repository:**
   - Fetch or inspect the repo's `README.md`, `SKILL.md` (if present), license, and CLI/API usage.
2. **Decide: New Module vs. Merge:**
   - If the repo covers a **new domain** (e.g., *Color Grading*, *3D Blender*, *AI Storyboard*, *Thumbnail Generation*), create a new folder `skills/<new-slug>/SKILL.md`.
   - If it enhances an **existing domain** (e.g., another talking-head editor or Remotion helper), merge its best patterns into the existing module instead of duplicating.
3. **Respect Licenses:**
   - Do not copy-paste restricted proprietary source code. Write clean, original agent instructions that integrate with the upstream CLI/API, and record the repo URL and license in `SOURCES.md`.
4. **Register everywhere in `video-master`:**
   - Create/update `skills/<slug>/SKILL.md` with clear YAML frontmatter (`name`, `description`) and actionable steps.
   - Add `"skills/<slug>"` to `plugin.json` (if new).
   - Add a routing row to `skills/video-master/SKILL.md`.
   - Add the module to the table in `README.md` and credit the source in `SOURCES.md`.
5. **Summary for Git:**
   - Show the user what was added/updated and provide a ready-to-run `git add . && git commit -m "feat: add <slug> skill" && git push` command.

## Workflow: Creating a Custom Skill from Scratch

1. Ask 1–2 clarifying questions if the goal or tools are ambiguous (e.g., preferred software, input/output format).
2. Draft a concise, high-signal `skills/<slug>/SKILL.md` (When to Use, Pipeline/Steps, Rules, Deliverables).
3. Register it in `plugin.json`, `skills/video-master/SKILL.md`, and `README.md`.
