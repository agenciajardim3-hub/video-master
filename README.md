# 🎬 VIDEO MASTER

Uma suite modular e expansível de **Agent Skills** para produção completa de vídeo e áudio com IA — compatível com **Antigravity**, **Claude Code**, **Cursor** e **Codex**.

Em vez de um único prompt gigante, o **Video Master** usa uma **skill orquestradora (`video-master`)** que aciona apenas os módulos necessários sob demanda, mantendo o contexto limpo e permitindo adicionar novas skills do GitHub a qualquer momento.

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
| **`audio-voice`** | Narração (TTS), clonagem de voz e tratamento de áudio com Fish Audio + FFmpeg | `fishaudio/fish-audio-plugin` |
| **`threejs-motion`** | Animação 3D/2.5D programática, cenas, partículas, produtos e câmera com renderização local quando disponível | Three.js + FFmpeg / Remotion |
| **`pavo-agnes-video`** | Geração de vídeo realista com prioridade para modelos gratuitos da Agnes na Pavo, quando disponíveis | Pavo / Agnes AI |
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
