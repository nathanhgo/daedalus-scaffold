# Commits (carregado sob demanda)

- **Idioma**: inglês (consistente com código e identificadores).
- **Formato**: Conventional Commits: `<type>(<optional-scope>): <imperative description>`.
  - Tipos: `feat`, `fix`, `refactor`, `test`, `docs`, `chore`, `style`, `perf`, `ci`.
  - Primeira linha curta (idealmente até 72 caracteres). Corpo opcional explicando o **porquê** quando não for óbvio pelo diff.
- **Nunca commite**: `.env`, `.env.*` (exceto `.env.example`), senhas, tokens, chaves privadas (`*.pem`, `*.key`), `node_modules/`, `.venv/`, `__pycache__/`, bancos locais (`*.db`, `*.sqlite3`) ou artefatos de build.
- Um commit por unidade lógica de trabalho. Não misture feature nova com refactor não relacionado.
- Se o commit avança um item de `specs/mvp.md`, atualize o checkbox antes de commitar.
