# Workflow: TDD e verificação guiada por fase

Todo código de comportamento segue o ciclo **red-green-refactor**:

1. **Red**: escreva o teste que descreve o comportamento esperado antes da implementação e confirme que ele falha ao rodar.
2. **Green**: escreva o mínimo de código para o teste passar.
3. **Refactor**: limpe o código mantendo a suíte verde e rode os testes novamente.

Escrever a implementação primeiro e o teste depois "para confirmar" não é aceitável.

## Comandos e estratégia de teste

- Os comandos de teste, lint e tipo moram em `specs/tests.md` e `specs/dev-setup.md` (e devem estar espelhados em `.vscode/tasks.json`).
- Se a infraestrutura de testes definida em `specs/stack.md` ainda não estiver configurada, sinalize ao usuário em vez de pular a etapa em silêncio.

## Exceção da Fase 0

- Documentação, configuração inicial, scaffold de pastas, `.vscode/tasks.json` e estilo puramente visual dispensam TDD.
- Qualquer função que tome decisão (cálculo, regra de negócio, validação, parser) exige teste.
- Não inicie a Fase 1 do MVP enquanto o comando de testes da Fase 0 não rodar verde.

## Verificação guiada ao final de cada fase do MVP

Antes de marcar uma fase inteira de `specs/mvp.md` como concluída e avançar para a próxima:

1. Rode a suíte completa de testes e o linter definidos em `specs/tests.md` e confirme que as tasks relevantes de `.vscode/tasks.json` funcionam.
2. Suba o aplicativo localmente seguindo `specs/dev-setup.md` (quando houver interface ou endpoint).
3. Inspecione a interface no navegador em tema claro e escuro: valide estados vazios, modais e elementos com atributo `hidden` (garantindo que regras CSS como `display: flex` não exponham botões ocultos; use `[hidden] { display: none !important; }`).
4. Apresente ao usuário um **checklist objetivo de verificação** cobrindo os itens daquela fase (passo a passo curto para validar funcionamento real e cenários de erro).
5. Aguarde a confirmação do usuário (ou rode verificação automatizada em browser/CLI quando autorizado) antes de iniciar a fase seguinte.

> Regra de ouro: nunca guarde estado volátil neste arquivo. O estado real do projeto fica em `specs/stack.md` e `specs/mvp.md`.
