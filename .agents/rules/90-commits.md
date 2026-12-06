# Commits (carregado sob demanda)

- **Idioma**: ingles (consistente com codigo e identificadores).
- **Formato**: Conventional Commits: `<type>(<optional-scope>): <imperative description>`.
  - Tipos: `feat`, `fix`, `refactor`, `test`, `docs`, `chore`, `style`, `perf`, `ci`.
  - Primeira linha curta (idealmente ate 72 caracteres). Corpo opcional explicando o **por que** quando nao for obvio pelo diff.
- **Nunca commite**: `.env`, `.env.*` (exceto `.env.example`), senhas, tokens, chaves privadas (`*.pem`, `*.key`), `node_modules/`, `.venv/`, `__pycache__/`, bancos locais (`*.db`, `*.sqlite3`) ou artefatos de build.
- Um commit por unidade logica de trabalho. Nao misture feature nova com refactor nao relacionado.
- Se o commit avanca um item de `specs/mvp.md`, atualize o checkbox antes de commitar.
