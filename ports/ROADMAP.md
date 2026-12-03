# Ports: Hermes Agent + Codex

> Plano aprovado em 02/12/2026 — código liberado.

## Contrato
- **Ideia:** fazer metodo-projeto, design-sistema, seguranca, comandos e Testador funcionarem no Hermes Agent e no Codex (OpenAI), com instalador próprio e honestidade sobre o que muda.
- **Prioridades:** 1. não quebrar nada do Claude Code · 2. checklist ao vivo e comandos funcionando · 3. Crítico/Testador com alternativa · 4. instalação em 1 comando.
- **Restrições:** não mexer nas skills do Claude Code além do necessário; nada instalado no PC sem o "pode"; sem push sem pedido; não redistribuir skills de terceiros.
- **Alvo:** instalar em 1 comando (Windows e Linux/mac); checklist abre em `http://127.0.0.1:8765`.
- **Escopo:** `ports/hermes/` e `ports/codex/` (cópia adaptada das skills + instalador); comandos viram regra "IA roda texto.py"; Crítico/Testador como etapa da própria IA quando não houver subagente; tabela no README (igual / adaptado / não existe).
- **Verificação:** conferir formato pela documentação oficial; teste real em cada plataforma só com o "pode".
- **Pronto quando:** as 2 pastas com instalador, tabela no README, teste real feito ou anotado em VERIFICAR DEPOIS.
- **Ambiente:** Windows 11, Python; Hermes e Codex no PC (a instalar com "pode").

## Checklist
### 1. Pesquisa
- [-] 1.1 Ler docs oficiais: formato de skills, comandos e subagentes do Hermes e do Codex
### 2. Hermes
- [-] 2.1 Gerar `ports/hermes/` (skills + comandos adaptados)
- [-] 2.2 Instaladores `install.ps1` / `install.sh`
- [ ] 2.3 Teste real (com o "pode") — BLOQUEADO
### 3. Codex
- [-] 3.1 Gerar `ports/codex/` (skills + AGENTS.md/comandos)
- [-] 3.2 Instaladores
- [ ] 3.3 Teste real (com o "pode") — BLOQUEADO
### 4. Entrega
- [-] 4.1 Tabela no README (igual / adaptado / não existe)
- [-] 4.2 Conferir problemas e commit
