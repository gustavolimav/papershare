#!/usr/bin/env bash
# Single verification entrypoint: used by the Claude Code Stop hook and by humans.
# CI runs the same npm scripts (see .github/workflows).
set -euo pipefail

cd "$(dirname "$0")/.."

echo "==> prettier"
npm run lint:prettier:check
echo "==> eslint"
npm run lint:eslint:check
echo "==> typecheck"
npm run typecheck

# Integration tests need Docker (Postgres + MinIO). Never skip silently.
if command -v docker >/dev/null 2>&1 && docker info >/dev/null 2>&1; then
  echo "==> integration tests (npm test)"
  npm test
else
  echo "AVISO: Docker indisponivel; testes de integracao (npm test) NAO foram executados." >&2
  echo "AVISO: rode 'npm test' onde houver Docker antes de considerar a tarefa verificada." >&2
fi

echo "check.sh: ok"
