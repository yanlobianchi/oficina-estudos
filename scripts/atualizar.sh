#!/usr/bin/env bash
# Atualiza o clone da oficina-estudos (hook SessionStart do Claude Code). Nunca falha a sessão.
REPO="$(cd "$(dirname "$0")/.." && pwd)"
git -C "$REPO" pull --rebase --autostash -q >/dev/null 2>&1 || true
exit 0
