# Kickoff do Projeto: <Projeto>

> Guia rapido para comecar um projeto com o Daedalus Scaffold. Voce pode preencher os formularios de `specs/` manualmente (sem gastar tokens) ou pedir ao agente de IA para entrevistar voce e preencher os documentos.

## Como preencher os formularios

Todo arquivo de especificacao em `specs/` tem no topo um campo `Status`:

- `rascunho`: modelo inicial ainda nao revisado.
- `em preenchimento`: preenchido parcialmente pelo humano ou pela IA; ainda aguarda confirmacao.
- `confirmado`: aprovado pelo humano; o agente pode usar como base de implementacao.

Voce pode preencher tudo na mao antes de chamar a IA, ou preencher apenas o essencial de `specs/idea.md` e pedir para o agente completar o restante por entrevista.

## Ordem recomendada antes do codigo

1. **`specs/idea.md`**: problema, proposta, publico-alvo e fora de escopo.
2. **`specs/questions.md`**: a IA registra duvidas abertas (cada uma com o default que assumiria) e voce responde em lote.
3. **`specs/stack.md`**: define o que e `Real` hoje, o que e `Aspiracional` e o que foi `Descartado`.
4. **`specs/visual.md`**: se houver interface, preenche identidade, paleta, tipografia e confirma a lista de anti-padroes.
5. **`specs/mvp.md`**: quebra o projeto em Fase 0 (infraestrutura) + fases incrementais com checkboxes `[ ]`.
6. **`specs/tests.md`** e **`specs/dev-setup.md`**: definem comandos reais de execucao e teste.
7. **Atualize `AGENTS.md`**: preencha o resumo de 2 a 3 linhas no topo com a identidade final do projeto.
8. **Fase 0**: configure o esqueleto da aplicacao, linter, suite de testes e CI antes de iniciar a Fase 1.

## Prompt inicial sugerido (se quiser que a IA conduza a entrevista)

```text
Leia AGENTS.md, specs/00-kickoff.md e specs/idea.md.
Nao escreva codigo de aplicacao ainda.
Com base no que ja preenchi em specs/idea.md (se estiver vazio ou parcial, comece me perguntando), conduza uma entrevista curta comigo (no maximo 5 perguntas por vez, com a opcao recomendada marcada), preencha specs/idea.md, specs/questions.md, specs/stack.md, specs/visual.md e specs/mvp.md com Status: em preenchimento, e me apresente para revisao antes de iniciar a Fase 0.
```
