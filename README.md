# 🎬 VIDEO MASTER v1.9.4

Uma suite modular e expansível de **Agent Skills** para produção completa de vídeo e áudio com IA — compatível com **Antigravity**, **Claude Code**, **Cursor** e **Codex**.

Em vez de um único prompt gigante, o **Video Master** usa uma **skill orquestradora (`video-master`)** que aciona apenas os módulos necessários sob demanda, mantendo o contexto limpo e permitindo adicionar novas skills do GitHub a qualquer momento.

---

## Como usar — com ou sem OmniRoute

**Não é necessário instalar OmniRoute, contratar VPS, usar Docker ou criar conta em todas as IAs.** A Video Master é uma coleção de instruções para agentes; a execução depende das ferramentas e permissões do ambiente. Comece com uma IA que consiga ler a skill, acessar arquivos e executar ferramentas de produção. Contas externas só são necessárias quando a tarefa realmente usa aquele provedor.

### Comece em 3 passos
1. Instale as skills pelo método compatível com seu agente, ou peça que consulte o repositório e carregue o orquestrador e os módulos necessários. Consultar o GitHub não equivale a instalar permanentemente a skill.
2. Envie seu vídeo, storyboard ou tema.
3. Diga: **Use a Video Master no modo automático e gratuito, sem OmniRoute.** O agente deve detectar recursos disponíveis, executar o que puder e informar bloqueios reais.

### IAs e serviços recomendados (escolha apenas os necessários)

| Finalidade | Provedores candidatos | Como acessar sem OmniRoute |
| --- | --- | --- |
| Planejamento e roteiro | IA do próprio agente; [Gemini](https://ai.google.dev/), [Groq](https://console.groq.com/), [Cerebras](https://cloud.cerebras.ai/), [OpenRouter](https://openrouter.ai/) | Ferramenta nativa ou API própria; verificar modelo e franquia |
| Imagens | Ferramenta nativa, [FLUX](https://github.com/black-forest-labs/flux), [Pollinations](https://pollinations.ai/), Gemini | Local, ferramenta nativa ou API oficial compatível |
| Vídeos realistas | [Pavo / Agnes](https://app.pavo-ai.work/), [MiniMax](https://platform.minimax.io/), [WAN](https://github.com/Wan-Video) | Interface autorizada, API oficial disponível ou modelo local |
| Narração neural PT-BR | [ElevenLabs](https://elevenlabs.io/), [MiniMax Speech](https://platform.minimax.io/), [Fish Audio](https://fish.audio/), modelos neurais locais | Conta/API própria ou execução local; validar voz e licença |
| Animação 3D e 2.5D | [Three.js](https://threejs.org/) | Node.js e renderizador WebGL compatível |
| Motion graphics | [Remotion](https://www.remotion.dev/), [HyperFrames](https://github.com/heygen-com/hyperframes) | Instalação sob demanda, conforme licença |
| Edição, áudio, MP4 | [FFmpeg](https://ffmpeg.org/) | Executável local ou ambiente com capacidade de renderização |

Não é obrigatório possuir nenhuma conta específica. Para editar vídeos existentes, FFmpeg e ferramentas de transcrição podem ser suficientes. Para cenas programáticas, Three.js pode evitar a necessidade de geradores de vídeo. Para narração, escolha um único provedor neural adequado. Planos gratuitos, APIs, créditos, limites e direitos comerciais variam; confirme no momento de uso. Gratuito na interface web não significa API gratuita. ElevenLabs gratuito não autoriza uso comercial conforme seus termos divulgados; verifique a licença vigente. Não há garantia de franquias gratuitas recorrentes de MiniMax, Fish Audio ou Pavo. Custos locais de infraestrutura e processamento podem existir.

### Modos de execução

| Comando | Comportamento |
| --- | --- |
| Automático (padrão) | Detecta recursos nativos, diretos, locais e gateway opcional; sem cobranças adicionais por padrão |
| Direto / sem OmniRoute | Usa ferramentas nativas, APIs próprias e renderizadores locais, sem gateway |
| OmniRoute | Prioriza rotas verificadas da instância do próprio usuário |
| Gratuito (padrão de custo) | Bloqueia chamadas com custo adicional ou custo não verificável |
| Local | Sem inferência externa; usa ferramentas e modelos locais disponíveis |
| Premium | Serviços pagos somente com orçamento e aprovação explícitos |

Roteamento e custo são independentes: diga, por exemplo, "Use a Video Master com OmniRoute, no modo gratuito". A preferência pode ser salva de forma privada quando o agente suportar persistência.

### OmniRoute (opcional, somente para quem já deseja usar um gateway)

Configure no seu ambiente privado a URL e a chave, por exemplo pelas variáveis de convenção da Video Master `VIDEOMASTER_GATEWAY_URL` e `VIDEOMASTER_GATEWAY_API_KEY`. Elas não são variáveis nativas garantidas do OmniRoute. Use a documentação da sua instalação para descobrir os endpoints, modelos e modalidades realmente disponíveis. Rotas sugeridas (não são rotas nativas garantidas): `videomaster-free-text`, `videomaster-free-image`, `videomaster-free-video`, `videomaster-free-tts`, `videomaster-free-audio`. Confirme que inclusive os fallbacks do gateway não cobram antes de executar uma chamada gratuita. Se uma modalidade não estiver disponível, use alternativa direta autorizada ou informe a limitação. Nunca publique tokens, chaves ou endereços privados no GitHub.

Veja [o módulo de roteamento universal](skills/ai-provider-routing/SKILL.md). Nenhuma conta pessoal do autor é compartilhada com quem instala esta skill.

---

## 🤖 Instalação Rápida (para quem recebeu este link)

### Opção 1: Peça para a sua IA instalar (Zero Código)
Copie e envie esta mensagem para o seu agente (Antigravity, Claude Code, Cursor ou Codex):

> **"Instale o plugin/skills do repositório `https://github.com/agenciajardim3-hub/video-master` seguindo as instruções do README."**

### Opção 2: Via `npx skills` (Claude Code / Codex / compatíveis)
```bash
npx skills add agenciajardim3-hub/video-master
```

### Opção 3: Script de Instalação (Antigravity / Local)

**Windows (PowerShell):**
```powershell
git clone https://github.com/agenciajardim3-hub/video-master.git "$env:USERPROFILE\.gemini\config\plugins\video-master"
```
*(Ou rode `./install.ps1` dentro da pasta clonada.)*

**macOS / Linux:**
```bash
git clone https://github.com/agenciajardim3-hub/video-master.git "$HOME/.gemini/config/plugins/video-master"
```
*(Ou rode `./install.sh` dentro da pasta clonada.)*

---

## 🤖 Instruções para Agentes de IA (Auto-Instalação)

If a user asks you to install this repository:
1. Detect which agent environment you are running in:
   - **Antigravity:** Clone this repository into `~/.gemini/config/plugins/video-master` (Windows: `%USERPROFILE%\.gemini\config\plugins\video-master`).
   - **Claude Code / Codex:** Run `npx skills add <repo-url>` or copy the folders inside `skills/` into `~/.claude/skills/` (or `.claude/skills/` in the project).
   - **Cursor:** Copy the folders inside `skills/` into `.cursor/skills/` or reference `skills/video-master/SKILL.md`.
2. Do **not** eagerly install heavy external dependencies (FFmpeg, Remotion, HyperFrames, Fish Audio, DaVinci Resolve). Each module checks and installs its own dependencies **on demand** when the user actually runs that workflow.
3. Confirm installation and tell the user they can start by describing any video or audio task (e.g., *"Edita esse vídeo talking-head"*, *"Cria um Reel 9:16"*, *"Faz uma vinheta em Remotion"*).

---

## 🧩 Módulos Inclusos

| Módulo | O que faz | Base / Inspiração |
| :--- | :--- | :--- |
| **`video-master`** | 🧠 Orquestrador principal — entende o pedido e combina os módulos certos | Arquitetura modular |
| **`talking-head-edit`** | Cortes de silêncio, remoção de vícios ("uh/um"), retakes, zoom dinâmico, áudio `-14 LUFS` e legendas `.srt` | `video-edit-skill`, `OneTake`, `agent-video-editor`, `Ultimate-Video-Editing-Skills` |
| **`shorts-repurpose`** | Transforma podcasts, aulas e lives em cortes verticais `9:16` com reenquadramento e legendas dinâmicas | `Lemo Opuscar` |
| **`remotion-motion`** | Motion graphics e vídeos programáticos em React/TypeScript com curvas e princípios profissionais de animação | `remotion-dev/skills`, `claude-remotion-skill`, `claude-animation-skills` |
| **`hyperframes-html-video`** | Cria e renderiza vídeos `.mp4` usando HTML, CSS e JavaScript via CLI | `heygen-com/hyperframes` |
| **`viral-clone-dsl`** | Desconstrói vídeos de referência, edição ancorada em palavras e geração de variações em lote | `hypit-ai/hypit` |
| **`collage-broll`** | Gera cenas de apoio (B-roll) em estilo colagem digital / recorte de papel animado a partir de imagens e prints | `GBRO Collage B-Roll` |
| **`davinci-resolve`** | Cortes por transcrição e ritmo de vlog integrados ao DaVinci Resolve | `appariciojunior/video-editor-skills` |
| **`audio-voice`** | Narração (TTS), clonagem de voz e tratamento de áudio com ElevenLabs, MiniMax Speech, Fish Audio, edge-tts + FFmpeg | `fishaudio/fish-audio-plugin`, `rany2/edge-tts` |
| **`threejs-motion`** | Animação 3D/2.5D programática, cenas, partículas, produtos e câmera com renderização local quando disponível | Three.js + FFmpeg / Remotion |
| **`cinematic-film`** | Documentários e explainers narrados, desenhados em código sobre um painel cinematográfico com câmera contínua e eventos sincronizados à fala | `Moh4696/cinematic-skill` (MIT) |
| **`pavo-agnes-video`** | Geração de vídeo realista com prioridade para modelos gratuitos da Agnes na Pavo, quando disponíveis | Pavo / Agnes AI |
| **`ai-provider-routing`** | Roteamento universal de IA, modo gratuito, direto, local e OmniRoute opcional | Provedores nativos e APIs oficiais |
| **`skill-importer`** | ➕ Importa novas skills de repositórios do GitHub ou cria módulos novos e registra no `video-master` | Expansão contínua |

---

## ➕ Como adicionar ou criar novas skills depois

Basta mandar um link do GitHub ou uma ideia para o seu agente:
- *"Usa o `skill-importer` para adicionar essa skill do GitHub no meu Video Master: `<URL>`"*
- *"Usa o `skill-importer` para criar uma nova skill de Color Grading no Video Master"*

O agente vai criar o novo módulo em `skills/`, atualizar o catálogo em `skills/video-master/SKILL.md`, registrar no `plugin.json` e documentar em `SOURCES.md`. Depois é só dar `git push`!

---

## 📜 Créditos e Licenças

Veja [SOURCES.md](./SOURCES.md) para a lista completa de repositórios, autores e licenças originais que inspiram ou integram esta suite.

## Narração neural econômica

O módulo `audio-voice` prioriza ElevenLabs quando a franquia, a qualidade e a licença permitirem. O plano gratuito não autoriza uso comercial; para anúncios e clientes, utilize um provedor com licença adequada. Fish Audio e outras vozes neurais continuam como alternativas.

## Produção inteligente — v1.5.0

Não é necessário escolher uma ferramenta ou mencionar OmniRoute: depois de ativar a skill, peça simplesmente o vídeo desejado. O agente detecta recursos autorizados e começa automaticamente, com custo adicional zero por padrão.

| Módulo | Função |
| --- | --- |
| [audio-director](skills/audio-director/SKILL.md) | Direção de trilhas, ambientação, efeitos e mixagem |
| [auto-quality-control](skills/auto-quality-control/SKILL.md) | Inspeção do vídeo renderizado, correção e nova validação |
| [asset-cache](skills/asset-cache/SKILL.md) | Cache privado de ativos e reaproveitamento de gerações |
| [free-ai-discovery](skills/free-ai-discovery/SKILL.md) | Descoberta e verificação de provedores gratuitos |
| [visual-consistency](skills/visual-consistency/SKILL.md) | Bíblia visual e continuidade entre cenas |
| [zero-configuration](skills/zero-configuration/SKILL.md) | Inicialização automática sem questionário técnico ou gateway obrigatório |
| [smart-render](skills/smart-render/SKILL.md) | Seleção de renderizador conforme hardware e recursos |
| [cost-controller](skills/cost-controller/SKILL.md) | Bloqueio de custos não autorizados e registro de consumo |

Os módulos são fluxos de instruções para agentes, não um serviço executável independente. A disponibilidade de ferramentas, cache persistente, APIs, renderização e validação depende do ambiente. Nenhuma cobrança deve ocorrer sem autorização; franquias e licenças devem ser verificadas. O gateway continua opcional.

## v1.6.0 — Procedural Visual Engine

O [novo módulo](skills/procedural-visual-engine/SKILL.md) gera descrições JSON editáveis para imagens e cenas programáticas com SVG, HTML/CSS, Canvas, Fabric.js, Konva, Three.js e Lottie. Playwright pode capturar layouts e FFmpeg montar animações. A skill prioriza esses recursos quando adequados, evitando consumir créditos de geração de imagens sem necessidade. JSON por si só não gera imagens; o agente precisa de um renderizador compatível. Não é necessário OmniRoute, nem instalar todos os motores. A geração fotográfica continua disponível conforme recursos, custo e licença.

## v1.7.0 — Produção de vídeo híbrida e JSON opcional

Modo automático por padrão: a skill escolhe o melhor motor por cena. Modos explícitos: programático, generativo e híbrido. JSON é opcional em todos; OmniRoute também. A política de custo permanece gratuita por padrão, independente do modo criativo. Qualidade premium é obrigatória; não substituir silenciosamente realismo por slides ou zooms repetitivos.

- [json-video-engine](skills/json-video-engine/SKILL.md)
- [animation-library](skills/animation-library/SKILL.md)
- [scene-builder](skills/scene-builder/SKILL.md)
- [batch-video-generator](skills/batch-video-generator/SKILL.md)
- [template-engine](skills/template-engine/SKILL.md)
- [timeline-director](skills/timeline-director/SKILL.md)
- [hybrid-scene-router](skills/hybrid-scene-router/SKILL.md)

Bibliotecas de direção de movimento, cinema e design são definidas no módulo animation-library. Produção em lote permite reaproveitar templates e renderizar múltiplos projetos com piloto, cache, controle de recursos e validação individual. Estes módulos são instruções operacionais, não um runtime executável completo; adaptadores e presets precisam existir ou ser implementados e testados no ambiente.

## v1.8.0 — CSS Motion Engine

Novo módulo [CSS Motion Engine](skills/css-motion-engine/SKILL.md): HTML/CSS/JS, animações CSS, GSAP opcional, SVG, perspectiva, máscaras, partículas, tipografia cinética e transições premium. Renderização determinística por frame com Playwright e FFmpeg quando disponíveis; integração com JSON opcional, Three.js, Remotion e HyperFrames. O modo automático escolhe o motor por cena; CSS e OmniRoute não são obrigatórios. Prioriza qualidade e custo adicional zero, sem cobrar sem autorização. As bibliotecas de efeitos são receitas de direção e implementação, não presets executáveis já instalados; renderizadores e resultados precisam ser testados no ambiente.

## v1.9.0 — Motores visuais avançados

11 módulos opcionais: [manim-motion](skills/manim-motion/SKILL.md), [blender-python](skills/blender-python/SKILL.md), [motion-canvas](skills/motion-canvas/SKILL.md), [pixijs-motion](skills/pixijs-motion/SKILL.md), [glsl-shaders](skills/glsl-shaders/SKILL.md), [rive-motion](skills/rive-motion/SKILL.md), [p5-generative](skills/p5-generative/SKILL.md), [d3-data-motion](skills/d3-data-motion/SKILL.md), [maplibre-motion](skills/maplibre-motion/SKILL.md), [opencv-video](skills/opencv-video/SKILL.md), [mediapipe-tracking](skills/mediapipe-tracking/SKILL.md). Seleção automática conforme cena, hardware, qualidade e custo; não é necessário instalar todos os motores. JSON e OmniRoute permanecem opcionais. As integrações são instruções operacionais, não instalações ou adaptadores executáveis já testados. Verificar dependências, licenças, custos e saída real antes de entregar.

## v1.9.1 — Protocolo obrigatório de edição de vídeos enviados

Antes de editar criativamente um vídeo enviado, transcrever a fala real com timestamps, analisar conteúdo e imagens, planejar inserções relevantes ao trecho falado e aplicar direção de arte premium. Preservar voz, sentido, rostos, arquivos originais e proporção original por padrão. Conversões solicitadas exigem reenquadramento inteligente por cena, sem esticar, cortar elementos importantes ou substituir o vídeo por imagens aleatórias. Validar a mídia renderizada, enquadramento, sincronismo e pertinência das imagens antes de entregar. Se não houver acesso à fala ou à renderização, informar o impedimento, sem inventar transcrição ou afirmar testes não realizados. Ver protocolo completo em [video-master](skills/video-master/SKILL.md). A regra é operacional e depende das ferramentas disponíveis.

## v1.9.2 — Colorização natural e controlada

Preservar a aparência original por padrão, corrigir somente o necessário, evitar saturação/contraste agressivos e mudanças bruscas entre trechos. Comparar quadros originais e processados no mesmo instante, verificar tons de pele, detalhes de sombras e altas luzes, continuidade e espaço de cor. Correções intensas são permitidas quando justificadas e validadas. Se piorar o resultado, reduzir ou remover o filtro. Sem inspeção, preferir cores originais ou conversão técnica necessária e informar a limitação. Ver protocolo obrigatório no [orquestrador](skills/video-master/SKILL.md).

## v1.9.3 — Diagnóstico e melhoria visual obrigatórios

Sempre analisar a imagem real antes de corrigir. Diagnosticar por cena exposição, cores, nitidez, ruído, foco, enquadramento, estabilidade e artefatos. Corrigir apenas defeitos observados, de forma progressiva e reversível. Comparar antes/depois, preservar rostos, proporções e texturas naturais, rejeitar efeitos grotescos e reverter qualquer tratamento que piore a imagem. Inspecionar a prévia em movimento e o arquivo final, registrar decisões e informar limitações de análise. Se a imagem já estiver boa, preservar. Ver protocolo no [orquestrador](skills/video-master/SKILL.md). Regra obrigatória, não garantia de ferramentas instaladas ou testes executados.

## v1.9.4 — Catálogo externo de estilos

Novo módulo [external-style-catalog](skills/external-style-catalog/SKILL.md): descoberta e roteamento de referências externas, incluindo o catálogo 1:N de Gabriel Sartori (168 entradas anunciadas em 15/12/2026). Inclui links das cinco categorias, 15 referências individuais e direcionamento para motores já existentes. Arquivos originais protegidos por login não foram importados; o módulo não é uma cópia nem uma instalação dessas 168 peças. Importações futuras exigem acesso autorizado, revisão e licença compatível. Todos os módulos e protocolos anteriores foram preservados.
