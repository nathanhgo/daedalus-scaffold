# Workflow: TDD e verificacao guiada por fase

Todo codigo de comportamento segue o ciclo **red-green-refactor**:

1. **Red**: escreva o teste que descreve o comportamento esperado antes da implementacao e confirme que ele falha ao rodar.
2. **Green**: escreva o minimo de codigo para o teste passar.
3. **Refactor**: limpe o codigo mantendo a suite verde e rode os testes novamente.

Escrever a implementacao primeiro e o teste depois "para confirmar" nao e aceitavel.

## Comandos e estrategia de teste

- Os comandos de teste, lint e tipo moram em `specs/tests.md` e `specs/dev-setup.md`.
- Se a infraestrutura de testes definida em `specs/stack.md` ainda nao estiver configurada, sinalize ao usuario em vez de pular a etapa em silencio.

## Excecao da Fase 0

- Documentacao, configuracao inicial, scaffold de pastas e estilo puramente visual dispensam TDD.
- Qualquer funcao que tome decisao (calculo, regra de negocio, validacao, parser) exige teste.
- Nao inicie a Fase 1 do MVP enquanto o comando de testes da Fase 0 nao rodar verde.

## Verificacao guiada ao final de cada fase do MVP

Antes de marcar uma fase inteira de `specs/mvp.md` como concluida e avancar para a proxima:

1. Rode a suite completa de testes e o linter definidos em `specs/tests.md`.
2. Suba o aplicativo localmente seguindo `specs/dev-setup.md` (quando houver interface ou endpoint).
3. Apresente ao usuario um **checklist objetivo de verificacao** cobrindo os itens daquela fase (passo a passo curto para validar funcionamento real e cenarios de erro).
4. Aguarde a confirmacao do usuario (ou rode verificacao automatizada em browser/CLI quando autorizado) antes de iniciar a fase seguinte.

> Regra de ouro: nunca guarde estado volatil neste arquivo. O estado real do projeto fica em `specs/stack.md` e `specs/mvp.md`.
