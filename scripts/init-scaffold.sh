#!/usr/bin/env bash
# Inicializa o Daedalus Scaffold para um novo projeto.
# Uso: ./scripts/init-scaffold.sh "<Nome do Projeto>" [--private] [--keep-readme]
set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Uso: $0 \"<Nome do Projeto>\" [--private] [--keep-readme]"
  exit 1
fi

PROJECT_NAME="$1"
shift

PRIVATE_MODE=0
KEEP_README=0

for arg in "$@"; do
  case "$arg" in
    --private) PRIVATE_MODE=1 ;;
    --keep-readme) KEEP_README=1 ;;
    *)
      echo "Opção desconhecida: $arg"
      echo "Uso: $0 \"<Nome do Projeto>\" [--private] [--keep-readme]"
      exit 1
      ;;
  esac
done

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

escaped_name=$(printf '%s' "$PROJECT_NAME" | sed 's/[&|\\]/\\&/g')

replace_placeholder() {
  local file="$1"
  [ -f "$file" ] || return 0
  local tmp
  tmp=$(mktemp)
  sed "s|<Projeto>|$escaped_name|g" "$file" > "$tmp"
  mv "$tmp" "$file"
}

replace_placeholder "AGENTS.md"
replace_placeholder "PROJECT_README.template.md"
for f in specs/*.md; do
  replace_placeholder "$f"
done

if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  git config core.hooksPath .githooks
  chmod +x .githooks/pre-commit 2>/dev/null || true
  echo "Hook local ativado: git config core.hooksPath .githooks"
else
  echo "Aviso: diretório não é um repositório Git. Rode 'git init && git config core.hooksPath .githooks' quando inicializar o Git."
fi

if [ "$PRIVATE_MODE" -eq 1 ]; then
  if ! grep -qxF "# Daedalus private mode (AI tooling kept out of Git)" .gitignore 2>/dev/null; then
    cat >> .gitignore <<'EOF'

# Daedalus private mode (AI tooling kept out of Git)
AGENTS.md
CLAUDE.md
.agents/
specs/
EOF
    echo "Modo privado: AGENTS.md, CLAUDE.md, .agents/ e specs/ adicionados ao .gitignore."
  fi

  if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    git rm -r --cached --ignore-unmatch AGENTS.md CLAUDE.md .agents specs >/dev/null 2>&1 || true
    echo "Modo privado: arquivos de IA removidos do índice do Git (mantidos localmente)."
  fi
else
  echo "Modo padrão: specs/, AGENTS.md, CLAUDE.md e .agents/ permanecem versionados no Git."
fi

if [ "$KEEP_README" -eq 0 ] && [ -f "PROJECT_README.template.md" ]; then
  mv PROJECT_README.template.md README.md
  echo "README.md substituído pelo modelo limpo do projeto."
fi

echo ""
echo "Daedalus inicializado para: $PROJECT_NAME"
echo "Próximos passos:"
echo "  1. Preencha specs/idea.md (ou abra specs/00-kickoff.md e peça ao agente para conduzir a entrevista)."
echo "  2. Revise e confirme specs/stack.md e specs/visual.md antes de codar."
echo "  3. Comece pela Fase 0 em specs/mvp.md (incluindo .vscode/tasks.json)."
