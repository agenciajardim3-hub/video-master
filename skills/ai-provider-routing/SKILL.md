---
name: ai-provider-routing
description: Universal optional AI gateway and direct-provider routing for Video Master. Discover authorized free or licensed text, image, video and neural speech capabilities with or without OmniRoute.
---

# Universal AI Provider Routing

OmniRoute is OPTIONAL. Never require a gateway, VPS, Docker, a particular provider account, or all API keys to start Video Master. The default works with the host's available native tools, direct provider integrations and local renderers.

## Independent settings
- Routing: auto (default), direct, omniroute, local. Cost: free (default, no additional paid calls), premium (explicit per-project budget approval required). "Modo gratuito" selects free cost; "modo OmniRoute" selects gateway routing without authorizing paid calls. "Modo local" prohibits external inference calls. A user can combine settings, e.g. OmniRoute + gratuito.
- Resolve current request first, then user-private saved preferences if supported, then defaults. Never persist secrets in skill files. If persistence is unavailable, keep preferences for the current session only and say so.
- In auto mode, use suitable native host tools, authorized configured gateway, direct APIs or local tools according to quality, license and incremental cost; no gateway setup is necessary. In direct mode skip gateway. In OmniRoute mode prefer verified compatible configured routes; use direct alternatives only if the user has not required gateway-only execution and privacy/cost rules permit, and disclose the fallback. If gateway-only fails, report the blocker.
- Use local programmatic rendering (Three.js, FFmpeg, Remotion or HyperFrames as licensed and available) for suitable scenes regardless of gateway routing, unless the requested workflow forbids it.

## Optional OmniRoute configuration
- Read user-private runtime configuration such as VIDEOMASTER_GATEWAY_URL and VIDEOMASTER_GATEWAY_API_KEY through authorized secure mechanisms; optional per-modality model/route IDs may be configured. These are Video Master convention names, not guaranteed OmniRoute-native variables.
- Confirm actual instance documentation, authentication, model catalog, modalities, route IDs, pricing, free quota and fallback policy before sending content. Do not guess endpoints or treat a chat-completion endpoint as a media endpoint. Do not send gateway credentials to unrelated domains. Use HTTPS for remote gateways unless explicitly approved secure local transport.
- Suggested route names (not built-in): videomaster-free-text, videomaster-free-image, videomaster-free-video, videomaster-free-tts, videomaster-free-audio. Map only to actual verified routes. In free mode, require evidence that the entire route including server-side fallback cannot incur paid charges. If uncertain, do not call it. Do not reconfigure or delete unrelated gateway routes.
- Use only supported official endpoints or connectors. Verify returned media/job status and actual costs, avoid duplicate submissions, and use bounded retries.

## Direct/native alternatives (no gateway)
- Text/creative planning: host assistant, or available Gemini, Groq, Cerebras, OpenRouter free models if compatible.
- Images: native host image tools, FLUX (local or verified hosted offer), Pollinations, Gemini image models where eligible.
- Video: evaluate Pavo/Agnes via its module, MiniMax/Hailuo, WAN local or verified hosted generation; use suitable procedural Three.js/2.5D as alternative, not fake generative motion.
- Voice: ElevenLabs, MiniMax Speech, Fish Audio, suitable local neural models (e.g. Kokoro if PT-BR voice quality and license verified). Follow audio-voice quality gate; never basic robotic TTS. Preserve recorded speech.
- These are candidates, not guaranteed free endpoints or mandatory accounts. Verify availability, quota, license, commercial use, attribution, hardware, and cost for every selected provider/model. ElevenLabs free output is not licensed for commercial use under its stated free-plan terms; verify current terms. Do not assume MiniMax/Fish/Pavo recurring free API credits.
- Before requesting any login, inspect authorized existing tools and sessions. Never ask for secrets in chat, bypass restrictions, upload private media without appropriate authorization, or open paid subscriptions. If no suitable free option exists, provide a truthful partial result or approved alternative; do not silently downgrade quality.

## Output and validation
Report selected routing/cost mode, actual provider and model for each modality, estimated and observed charges where known, license suitability, verified files and any blockers. Preserve the orchestrator's voice, captions, storyboard and autonomy gates. Never claim an installed integration, successful generation or tested API without evidence.

## Mandatory production controls

Load ../zero-configuration/SKILL.md, ../cost-controller/SKILL.md and ../free-ai-discovery/SKILL.md for provider selection. Check ../asset-cache/SKILL.md before generating a duplicate asset. No gateway is required; do not ask about one merely because absent. Block all unverified or paid fallback calls in free mode.
