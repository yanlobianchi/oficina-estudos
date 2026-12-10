#!/usr/bin/env bash
# Instala a skill oficina-estudo em ~/.claude/skills para usar em qualquer projeto.
# A skill clona ou atualiza este repositório quando precisa (padrão: ~/oficina-estudos).
set -euo pipefail
ORIGEM="$(cd "$(dirname "$0")/.." && pwd)/.claude/skills/oficina-estudo"
DESTINO="${HOME}/.claude/skills/oficina-estudo"
mkdir -p "$(dirname "$DESTINO")"
rm -rf "$DESTINO"
cp -R "$ORIGEM" "$DESTINO"
echo "Skill instalada em $DESTINO"
echo "Dica: exporte OFICINA_ESTUDO_DIR=$(cd "$(dirname "$0")/.." && pwd) para a skill usar este clone."
