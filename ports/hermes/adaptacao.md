## Neste agente: Hermes Agent (vence o que estiver acima quando falar de Claude Code)
- **Pasta das skills:** `{DEST}` (no texto acima, "pasta desta skill" = `${HERMES_SKILL_DIR}`).
- **Checklist ao vivo:** rode o `servidor.py` em segundo plano pela ferramenta `terminal` e passe a ele o endereço
  `http://127.0.0.1:…` que aparecer; não há navegador lateral, ele abre no navegador dele.
- **Comandos do chat:** cada um é uma skill em `{DEST}/comandos/` e vira `/nome` sozinho (ex.: `/marcar 1.2`).
- **Testador e Crítico visual:** use `delegate_task`. Testador: `goal` = `Pasta: <projeto>` + `Passo X.Y`, `context` = o
  texto de `{DEST}/metodo-projeto/references/testador.md` e nada mais. Crítico: `goal` = prints + `Passo · o que é`,
  `context` = as regras da design-sistema §8. Sem `delegate_task` disponível: faça a checagem você mesmo numa etapa
  separada, só com essas regras, e escreva no histórico "checado pela própria IA (sem subagente)".
- **Prints:** só se o modelo tiver visão (`vision_analyze`); senão o Crítico fica `precisa-de-voce`.
- **Ferramentas do navegador do Claude (`mcp__Claude_Browser__*`)** não existem aqui: use o navegador que o Hermes tiver ou peça a ele.
