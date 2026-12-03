## Neste agente: Codex (vence o que estiver acima quando falar de Claude Code)
- **Pasta das skills:** `{DEST}` ("pasta desta skill" = `{DEST}/<nome da skill>`).
- **Checklist ao vivo:** rode o `servidor.py` em segundo plano e passe a ele o endereço `http://127.0.0.1:…` que
  aparecer; não há navegador lateral, ele abre no navegador dele.
- **Comandos do chat:** o Codex não tem comandos próprios instaláveis. Quando ele digitar `/marcar 1.2` (ou qualquer
  comando da lista da §2), use a skill `metodo-<comando>` (também dá para chamar com `$metodo-marcar 1.2`).
- **Testador:** subagente `testador` (em `~/.codex/agents/testador.toml`). Peça "spawn the testador agent" só com
  `Pasta: <projeto>` + `Passo X.Y`. **Crítico visual:** subagente `default` com as regras da design-sistema §8 + prints.
  Subagentes desligados: faça a checagem numa etapa separada e escreva no histórico "checado pela própria IA (sem subagente)".
- **Ferramentas do navegador do Claude (`mcp__Claude_Browser__*`)** não existem aqui: use o que o Codex tiver ou peça a ele.
