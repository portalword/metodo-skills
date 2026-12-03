# Verificar depois
## Instaladores (2.1–3.2)
- [ ] `python ports/portar.py hermes --testar` e `codex --testar` → "31 skills", sem ERRO (já passou aqui)
## Teste real Hermes (2.3) — BLOQUEADO
- [ ] Dar o "pode" para instalar o Hermes (instalador oficial hermes-agent.nousresearch.com) → rodar ports/hermes/install.ps1, abrir `hermes`, digitar `/falta` num projeto → lista aparece
- [ ] Conferir se `/check`, `/done`, `/todo`, `/details` não brigam com comandos do Hermes
- [ ] Windows nativo: confirmar se a pasta de skills é `~/.hermes/skills` ou `%LOCALAPPDATA%\hermes\skills`
## Teste real Codex (3.3) — BLOQUEADO
- [ ] Dar o "pode" para instalar o Codex (npm @openai/codex) e logar → rodar ports/codex/install.ps1, digitar `/falta` → a IA usa `metodo-falta`
- [ ] Pedir "spawn the testador agent" → subagente aparece em /subagents
