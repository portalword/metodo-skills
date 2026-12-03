---
description: Contrato: você preenche, o Claude corrige e grava (contract)
---
Contrato preenchido por ele (skill `metodo-projeto` §1). Pasta do projeto = pasta de trabalho atual. Extra: $ARGUMENTS

**Se esta mensagem ainda não traz o contrato preenchido:** mande só o modelo abaixo num bloco de código, para ele copiar e
completar, e termine a resposta (não espere rodando):

```
Ideia:
Prioridades (1 = mais importante):
Restrições (proibido / obrigatório):
Alvo (números: aparelho, tempo, tamanho, preço):
Escopo (telas e funções):
Controles (só se precisar):
Verificação (como conferir cada coisa):
Pronto quando:
Ambiente (onde roda, ferramentas):
```

**Quando ele mandar o modelo preenchido:**
1. Corrija sem mudar o sentido: português, clareza, adjetivos vagos viram números ou itens medíveis, contradições
   resolvidas. Parte vazia: deixe `(a definir)`; nunca invente o que ele não disse.
2. Grave no bloco `## Contrato` do `ROADMAP.md` (crie com `# Plano 1` se não existir), uma linha por parte
   (`- **Parte:** texto`), trocando só esse bloco. Contrato já assinado (linha "Plano aprovado em"): não sobrescreva;
   diga em uma linha e pare.
3. Aparece na aba Contrato do checklist. No chat, só:

```
## Contrato gravado
- Corrigi: <até 3 mudanças que ele deve olhar>
- A definir: <partes vazias, ou nada>
Aprovado ou muda algo?
```
