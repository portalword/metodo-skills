---
description: Fazer todos os passos sem esperar aprovado (goal-checklist)
---
Modo goal com checklist (skill `metodo-projeto`). Pasta do projeto = pasta de trabalho atual. Foco extra: $ARGUMENTS

1. Leia o `## Contrato` e o checklist do `ROADMAP.md`. Sem a linha "Plano aprovado em" no topo: não comece, diga isso em uma linha e pare.
2. Faça os subpassos `[ ]` em ordem, **um depois do outro, sem esperar "aprovado"** e sem perguntar nada no meio. Cada um com a qualidade normal da skill (feito de verdade, testado o que der).
3. Ao terminar cada subpasso: rode `python "~/.claude/skills/metodo-projeto/kit/checklist/texto.py" "<pasta do projeto>" metade <id>` (meio = feito, falta ele conferir) e acrescente em `VERIFICAR DEPOIS.md` a seção `## Nome (id)` com `- [ ] o que conferir → resultado esperado`.
4. Precisa de algo só dele (login, chave, escolha que muda o Contrato)? Não pare: anote em `VERIFICAR DEPOIS.md` como `BLOQUEADO`, pule e siga para o próximo.
5. Não fale nada no chat entre os subpassos.
6. Pare quando acabar o checklist ou o limite. Então encerre o goal (equivale a `/goal stop`: não continue sozinho) e mande só:

```
## Goal encerrado
Para conferir (/marcar id quando aprovar):
- 1.2 Nome curto
Bloqueados:
- 3.1 Nome — o que preciso de você
```
