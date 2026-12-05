---
name: asset-cache
description: Video Master asset cache workflow. Use as part of audiovisual production when relevant; obey the orchestrator and free-first provider rules.
---

# asset-cache

Reuse approved images, narration, music, scene code, textures and models when appropriate. Use a private per-user/project cache, content hashes and generation keys including source hashes, prompts, model/version, seed, dimensions, language, voice, license and relevant settings. Validate cached file existence, integrity, compatibility and rights before reuse. Never share private user assets across accounts or commit them to the public repo. Do not cache secrets. Invalidate when source or settings change; use atomic writes when supported and retain provenance. Track actual cache hits and avoided requests; estimate savings only with known prices. Respect retention and deletion requests. If persistent cache unavailable, use current-project files only.

Follow ../video-master/SKILL.md and ../ai-provider-routing/SKILL.md. Never claim execution or validation without evidence.
