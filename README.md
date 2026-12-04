# metodo-skills

**Plan first. One step at a time. A design system that stays consistent.**

Two AI agent skills that turn any coding AI (Claude Code, Gemini CLI, DeepSeek Harness, Codex, Cursor…) into a disciplined project
partner: it plans the whole project before writing code, builds it one approved step at a time, keeps a live checklist you
can tick and comment on, and designs the interface from a written rule book instead of guessing.

Created by **José** — Instagram [@jxj.jose.jxj](https://www.instagram.com/jxj.jose.jxj) — together with
[Claude](https://claude.ai) (Anthropic). Born while building a full desktop AI assistant in a few days.

> The skills' instructions are written in **Portuguese (pt-BR)**; any modern AI reads them fine and answers in your language.

---

## What's inside

| Skill | What it does |
|---|---|
| **metodo-projeto** (project method) | **Plan lock**: no code until the full `ROADMAP.md` is approved. Steps and sub-steps, one at a time; "approved" = tick + commit + next. Live checklist, `PLANOS-FUTUROS.md` (future ideas), "really done" checklist, no silent errors, security rules, git backups, performance checks. |
| **design-sistema** (design system) | HTML samples → you choose → rules written in `design/REGRAS.md` → components → screens → visual review. Universal principles (no explanatory text, color only with meaning, concentric corners, calm when idle, accessibility) plus a default style each project can override. |
| **seguranca** (security) | Security from plan to delivery: secrets, inputs, login and permissions, dependencies, headers, rate limits, LGPD, plus Terms of Use and Privacy Policy with recorded consent. A fixed review step before every delivery. Terms reduce legal risk but never remove it; have a lawyer review them. |

The two work as a pair: each one knows which rules belong to the other, and there is a clear priority order
(your request → project files → these skills → third-party skills → AI defaults), so rules never fight each other.

## Live checklist

Your `ROADMAP.md` becomes a page in a side tab (`http://127.0.0.1:8765`) that both you and the AI use:

- ✔ done · **–** half-done (yellow) · ☐ to do — click to cycle; the **current** item is highlighted.
- Comment on any item; the AI answers right below it.
- Tabs: **Checklist · Contract · Agents · Design**. Each contract has its own checklist; older ones open read-only. Ideas for later show under the contract.
- Light and dark mode.
- Runs on plain Python (standard library only) and listens only on `127.0.0.1`.

## Subagents

| Agent | What it does |
|---|---|
| **Visual critic** | Sees only screenshots, the contract and the design rules. Any defect = rejected. |
| **Tester** (`testador`) | Gets only the project folder and the step. Uses the program in a copy, tries to break it and answers with proof. No excuses: the developer can only fix. |

The **Agents** tab sets on/off, round limit, model, self-approval, delivery test, and "approve everything without tests"
(recorded as *approved without testing*).

## Chat commands

Every time the checklist opens (or when the AI can't open a browser) it sends this list — nothing else:

| Command | Shows / does |
|---|---|
| `/abrir-checklist` · `/open-checklist` | open the checklist page |
| `/checklist` | everything |
| `/falta` · `/todo` | what's left |
| `/feitos` · `/done` | what's done |
| `/atual` · `/current` | where we stopped |
| `/design` | visual rules |
| `/futuro` · `/future` | ideas for later |
| `/comentarios` · `/comments` | questions and answers |
| `/marcar` `/metade` `/desmarcar 1.2` · `/check` `/half` `/uncheck 1.2` | mark done · half-done · not done |
| `/comentar` · `/comment 1.2 text` | comment on an item |
| `/detalhes` · `/details 1.2` | more details (replies are short by default) |
| `/goal-passos` · `/goal-checklist` | does every step without waiting for your approval; at the end lists what you still need to check |
| `/contrato` · `/contract` | sends the contract template; you fill it, the AI corrects it and writes it to the Contract tab |

In **Claude Code** they are real slash commands. In other tools, type them in the chat; the AI runs
`kit/checklist/texto.py` and shows the result.

## Install

**Easiest:** tell your AI *"install metodo-skills from https://github.com/portalword/metodo-skills"*.

**Manual:**

```powershell
# Windows
git clone https://github.com/portalword/metodo-skills
powershell -ExecutionPolicy Bypass -File metodo-skills\install.ps1 -Harness all
```

```sh
# macOS / Linux
git clone https://github.com/portalword/metodo-skills
sh metodo-skills/install.sh all
```

| `-Harness` / argument | Installs into | Chat commands |
|---|---|---|
| `claude` (default) | `~/.claude` (Claude Code) | real `/commands` + testador agent |
| `gemini` | `~/.gemini` (Gemini CLI) | real `/commands` (`.toml`) |
| `agents` | `~/.agents` (DeepSeek Harness, Codex, opencode and other tools that read `SKILL.md`) | the skill itself answers them |
| `all` | all of the above | |

Then the installer asks before downloading the third-party skills from their **official** sources.
After changing a command in `commands/`, run `python tools/gerar-gemini.py` to rebuild the Gemini versions.

### Third-party skills (not included — installed from their authors)

| Skill | Used for | Source |
|---|---|---|
| design-taste-frontend | websites and landing pages | [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill) |
| interface-design | apps, dashboards, settings, tables | [Dammyjay93/interface-design](https://github.com/Dammyjay93/interface-design) |
| transitions-dev / transitions-polish | animations and motion timing | [transitions.dev](https://transitions.dev) (manual download, see their terms) |
| lgpd-skills (lgpd-audit + 18) | LGPD audit, used by `seguranca` | [goul4rt/lgpd-skills](https://github.com/goul4rt/lgpd-skills) |
| dataviz | charts and KPIs | built into some AI tools; skipped if missing |

They belong to their authors and are **not** redistributed here. `design-sistema` works without them and offers to install
any that are missing.

## How a project goes

1. *"Let's build an app that…"* → the AI asks questions and writes `ROADMAP.md`. **No code yet.**
2. You review it in the checklist tab, comment, and say **"approved"** → `Plano aprovado em …` is written at the top; code is unlocked.
3. With an interface: color/font/shape samples → you pick → `design/REGRAS.md`.
4. One sub-step at a time. Each "approved" ticks the item, commits, and starts the next one.
5. When a step closes, the AI reviews earlier steps for anything left `[ ]` or `[-]`.
6. Ideas for later go to `PLANOS-FUTUROS.md`, never straight into code.

## License

© José ([@jxj.jose.jxj](https://www.instagram.com/jxj.jose.jxj)). Free to **use** in your own projects, personal or
commercial. **Not allowed:** republishing, selling, or redistributing these skills (modified or not) as your own.
See [LICENSE](LICENSE).

## Hermes Agent e Codex

Precisa de Python 3.11+. O instalador copia as skills, adapta os caminhos e cria os comandos e o Testador.

| Plataforma | Windows | Linux / macOS | Pasta |
|---|---|---|---|
| Hermes Agent | `powershell -ExecutionPolicy Bypass -File ports\hermes\install.ps1` | `sh ports/hermes/install.sh` | `~/.hermes/skills/metodo/` |
| Codex | `powershell -ExecutionPolicy Bypass -File ports\codex\install.ps1` | `sh ports/codex/install.sh` | `~/.agents/skills/` + `~/.codex/agents/testador.toml` |

| Parte | Claude Code | Hermes Agent | Codex |
|---|---|---|---|
| Plano, ROADMAP, Contrato, PLANOS-FUTUROS, git | igual | igual | igual |
| design-sistema, seguranca | igual | igual | igual |
| Checklist ao vivo (`servidor.py`) | navegador lateral | adaptado: abre no seu navegador | adaptado: abre no seu navegador |
| Comandos `/marcar`, `/falta`… | comandos de verdade | adaptado: cada um é skill e vira `/nome` | adaptado: a IA reconhece `/nome`; ou `$metodo-nome` |
| Testador | subagente | adaptado: `delegate_task` | adaptado: subagente `testador` (TOML) |
| Crítico visual | subagente | adaptado: `delegate_task` | adaptado: subagente `default` |
| Prints para o Crítico | sim | só com modelo com visão | depende do modelo |
| Ferramentas do navegador do Claude | sim | não existe (navegador do Hermes ou você) | não existe |

Conferir sem instalar: `python ports/portar.py hermes --testar` (ou `codex`).
