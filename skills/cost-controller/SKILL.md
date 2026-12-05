---
name: cost-controller
description: Video Master cost controller workflow. Use as part of audiovisual production when relevant; obey the orchestrator and free-first provider rules.
---

# cost-controller

Default additional paid-call budget is zero; separate routing mode from cost policy. Before each billable or quota-consuming call, verify provider/model pricing, account eligibility, remaining quota, commercial rights and entire fallback chain. Block unknown or nonzero incremental charges in free mode; premium requires explicit approved budget and currency. Estimate units per scene, reserve headroom, record actual usage and remaining budget when observable, stop before exceeding limits. Cache approved assets, avoid duplicate jobs and bound retries. Never purchase credits, upgrade plans, rotate accounts to evade limits or expose secrets. Track infrastructure/compute costs separately; free API calls do not guarantee zero operating cost. Report estimates separately from measured charges, and mark unavailable billing data unknown.

Follow ../video-master/SKILL.md and ../ai-provider-routing/SKILL.md. Never claim execution or validation without evidence.
