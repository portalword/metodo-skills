---
name: seguranca
description: >
  Revisão de segurança do José para qualquer projeto com site, servidor, API, login, banco de dados ou dados de
  usuários: segredos, entradas, login e permissões, dependências, cabeçalhos, limites, dados pessoais (LGPD) e termos
  de uso. Use ao planejar um projeto desses (vira parte do Contrato), antes de cada Entrega, antes de publicar/deploy,
  e quando ele pedir "segurança", "brechas", "tá seguro?", "termos de uso" ou "política de privacidade". Funciona em
  par com a metodo-projeto (ritmo) e a design-sistema (tela de termos).
---

# Segurança

Regra de ouro: **na dúvida, o mais seguro.** Nada é "seguro o bastante" sem conferir. Achou brecha grave → para tudo,
avisa em uma linha e corrige antes de seguir.

## 1. No plano (Contrato)
- Projeto com usuários ou internet: em **Restrições**, ponha "segurança da skill `seguranca`" e "Termos + Privacidade";
  em **Escopo**, a tela de aceite dos termos; em **Verificação**, a revisão §3.
- Guarde só o dado pessoal que o produto precisa. Senha nunca em texto: hash forte (argon2/bcrypt).

## 2. Ao codar (sempre)
- **Segredos:** chave, senha e token nunca no código, no git, no front-end nem no chat. Ficam em variável de ambiente
  ou cofre do sistema; `.env` no `.gitignore`.
- **Entradas:** toda entrada do usuário é suspeita. Valide no servidor (tipo, tamanho, formato). Banco só com consulta
  parametrizada. Texto exibido sempre escapado (sem `innerHTML` com dado do usuário). Upload: tipo, tamanho e nome
  conferidos, salvo fora da pasta pública.
- **Login e permissões:** cada rota confere quem é e se pode. Nunca confie em id vindo do cliente. Sessão com cookie
  `HttpOnly`, `Secure`, `SameSite`; expira. Limite de tentativas no login e em formulários.
- **Rede:** HTTPS sempre. Cabeçalhos: `Content-Security-Policy`, `X-Content-Type-Options: nosniff`,
  `Referrer-Policy`, `frame-ancestors`. CORS só para as origens do próprio site.
- **Erros:** o usuário vê mensagem curta; detalhe técnico só no log. Log nunca guarda senha, token ou cartão.
- **Dependências:** só pacotes conhecidos e mantidos; versão fixa (lockfile). Nada baixado sem o "pode" dele.
- **Pagamento:** só por provedor (Stripe, Mercado Pago…); o site nunca vê nem guarda número de cartão.

## 3. Revisão (antes de cada Entrega e de publicar)
Rode e mostre o resultado, uma linha por item: `ok`, `falhou` (com o arquivo) ou `não se aplica`.
1. Busca por segredos no código e no histórico do git (chaves, `password=`, `token`, `.env` versionado).
2. Auditoria de dependências (`npm audit`, `pip-audit` ou equivalente).
3. Cada rota/ação testada sem login e com outro usuário: precisa ser recusada.
4. Entradas maliciosas nos campos: `<script>`, `' OR 1=1 --`, texto enorme, arquivo falso.
5. Cabeçalhos e HTTPS conferidos na resposta real.
6. Limite de tentativas funcionando.
7. Termos e Privacidade presentes, aceite gravado (§4).
8. Com dados pessoais: rode a skill `lgpd-audit` (terceiros, goul4rt/lgpd-skills, MIT) e traga os achados para esta
   lista. Ela para nos checkpoints jurídicos; respeite. Sem ela instalada, siga só os itens acima.
Qualquer `falhou` = Entrega não fecha. Item que só ele pode testar (domínio, servidor real) vai para "precisa de você".

## 4. Termos de Uso e Política de Privacidade
- Todo produto com usuários tem **Termos de Uso** e **Política de Privacidade** (LGPD), em páginas próprias, linkadas no
  rodapé e no cadastro.
- **Aceite:** caixa "Li e aceito os Termos de Uso e a Política de Privacidade", desmarcada, obrigatória para criar conta
  ou usar. Grave quem, quando (data e hora) e qual versão aceitou. Mudou a versão → pede o aceite de novo.
- **Conteúdo dos Termos:** o que o serviço faz e não faz; regras de uso e o que é proibido; conta e responsabilidade do
  usuário pela senha; conteúdo enviado pelo usuário; serviço "como está", sem garantia de funcionar sempre; limitação de
  responsabilidade dentro do que a lei permite; suspensão de conta; pagamentos e reembolso (se houver); mudanças nos
  termos; lei brasileira e foro; contato.
- **Conteúdo da Privacidade:** quais dados, para quê, base legal, com quem compartilha, por quanto tempo guarda, cookies,
  direitos do titular (ver, corrigir, apagar, levar os dados) e o contato do responsável.
- **Avise sempre, em uma linha:** termo nenhum isenta de tudo. No Brasil, cláusula que tira toda a responsabilidade pode
  ser anulada (CDC). Os termos reduzem o risco; antes de publicar, um advogado deve revisar.
- Política de Privacidade completa: use a sub-skill `lgpd-privacy-policy` quando instalada.
- Nunca copie termos de outro site: escreva para o produto, com o nome e o contato que ele der.
