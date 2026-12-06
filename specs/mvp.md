# MVP e Roteiro de Fases: <Projeto>

Status: rascunho <!-- opcoes: rascunho | em preenchimento | confirmado -->

> Convencao de checkboxes: `[ ]` pendente, `[~]` parcial, `[x]` concluido.
> Este e o UNICO lugar onde o status das features mora. Todo item `[~]` deve trazer o motivo e o bloqueio na mesma linha.
> Ao fechar uma fase inteira, siga a verificacao guiada descrita em `.agents/rules/10-workflow.md`.

## Bloqueios conhecidos

- Nenhum bloqueio registrado.

## Regras transversais (valem para todas as fases)

Regras de negocio, seguranca, expiracao, validacao e limites que nao pertencem a uma unica tela ou endpoint:

- Regra 1:
- Regra 2:

## Fase 0: Fundacao e infraestrutura

> Fase 0 e a unica que dispensa TDD (infraestrutura pura). Nao inicie a Fase 1 enquanto o comando de testes nao rodar verde.

- [ ] Especificacao inicial revisada (`idea.md`, `stack.md`, `visual.md`, `tests.md`)
- [ ] Estrutura inicial do projeto criada conforme `specs/stack.md`
- [ ] Runner de testes configurado e rodando verde em teste inicial (`specs/tests.md`)
- [ ] Linter / formatador configurado e rodando sem erros
- [ ] Comandos reais documentados em `specs/dev-setup.md`
- [ ] CI atualizado em `.github/workflows/ci.yml` com testes e lint da stack

### Criterio de aceite da Fase 0

- [ ] Projeto sobe localmente sem erros e suite de testes inicial passa.

## Fase 1: Nucleo do dominio (MVP minimo)

- [ ] <Feature 1 na linguagem do produto> (`caminho/do/arquivo`)
- [ ] <Feature 2 na linguagem do produto> (`caminho/do/arquivo`)

### Checklist de verificacao guiada (Fase 1)

- [ ] Testes automatizados verdes
- [ ] Fluxo principal testado manualmente de ponta a ponta

## Fase 2: <Proximo incremento>

- [ ] <Feature 3 na linguagem do produto> (`caminho/do/arquivo`)

## Fase 3: Polimento, resiliencia e entrega

- [ ] Tratamento de estados vazios, erros e limites de entrada
- [ ] Revisao de acessibilidade, responsividade e metadados (se aplicavel)
- [ ] Documentacao de deploy validada (`specs/deploy.md`)
