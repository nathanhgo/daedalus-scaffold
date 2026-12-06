# MVP e Roteiro de Fases: <Projeto>

Status: rascunho <!-- opções: rascunho | em preenchimento | confirmado -->

> Convenção de checkboxes: `[ ]` pendente, `[~]` parcial, `[x]` concluído.
> Este é o ÚNICO lugar onde o status das features mora. Todo item `[~]` deve trazer o motivo e o bloqueio na mesma linha.
> Trabalhe por **fatias verticais** (cada fase entrega algo utilizável de ponta a ponta, nunca "Fase 1 = só backend / Fase 2 = só frontend").
> Em trabalho multi-agente paralelo (`.agents/rules/30-multi-agent.md`), marque dono e branch inline: `[~] Feature X (owner: worker-a | branch: feat/x)`.
> Ao fechar uma fase inteira, siga a verificação guiada descrita em `.agents/rules/10-workflow.md`.

## Bloqueios conhecidos

- Nenhum bloqueio registrado.

## Regras transversais (valem para todas as fases)

Regras de negócio, segurança, expiração, validação e limites que não pertencem a uma única tela ou endpoint:

- Regra 1:
- Regra 2:

## Fase 0: Fundação e infraestrutura

> Fase 0 é a única que dispensa TDD (infraestrutura pura). Não inicie a Fase 1 enquanto o comando de testes não rodar verde.

- [ ] Onda 1 revisada (`idea.md`, `stack.md` e recorte inicial do `mvp.md`)
- [ ] Estrutura inicial do projeto criada conforme `specs/stack.md`
- [ ] Runner de testes configurado e rodando verde em teste inicial (`specs/tests.md`)
- [ ] Linter / formatador configurado e rodando sem erros
- [ ] Comandos reais documentados em `specs/dev-setup.md`
- [ ] Tasks de desenvolvimento configuradas em `.vscode/tasks.json` (servidor/backend, frontend, banco de dados, testes, lint e migrações conforme a stack)
- [ ] CI atualizado em `.github/workflows/ci.yml` com testes e lint da stack

### Critério de aceite da Fase 0

- [ ] Projeto sobe localmente sem erros, tasks de `.vscode/tasks.json` funcionam e suíte de testes inicial passa.

## Fase 1: Primeira fatia vertical (MVP mínimo ponta a ponta)

> Defina aqui o menor recorte que já entrega valor real ao usuário do início ao fim. Detalhe fases seguintes somente após validar esta fatia.

- [ ] <Fatia 1 na linguagem do produto> (`caminho/do/arquivo`)
- [ ] <Fatia 2 na linguagem do produto> (`caminho/do/arquivo`)

### Checklist de verificação guiada (Fase 1)

- [ ] Testes automatizados verdes e linter sem erros
- [ ] Fluxo principal testado no navegador/CLI (tema claro/escuro, estados vazios e atributos `hidden`)

## Fase 2: Próximo incremento (refinar após validar a Fase 1)

- [ ] <Incremento 1 na linguagem do produto> (`caminho/do/arquivo`)

## Fase 3: Polimento, resiliência e entrega

- [ ] Tratamento de estados vazios, erros e limites de entrada
- [ ] Revisão de acessibilidade, responsividade, acentuação PT-BR e metadados (se aplicável)
- [ ] Documentação de deploy validada (`specs/deploy.md`)
