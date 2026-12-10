#!/usr/bin/env bash
# Instala a skill oficina-estudo como LINK para este clone (mudanças no repo valem na hora)
# e registra um hook SessionStart que dá git pull neste clone a cada sessão do Claude Code.
set -euo pipefail
REPO="$(cd "$(dirname "$0")/.." && pwd)"
ORIGEM="$REPO/.claude/skills/oficina-estudo"
DESTINO="${HOME}/.claude/skills/oficina-estudo"
mkdir -p "$(dirname "$DESTINO")"
rm -rf "$DESTINO"
ln -s "$ORIGEM" "$DESTINO"
chmod +x "$REPO/scripts/atualizar.sh"

python3 - "$REPO" <<'PY'
import json, os, sys
repo = sys.argv[1]
p = os.path.expanduser('~/.claude/settings.json')
d = json.load(open(p)) if os.path.exists(p) else {}
d.setdefault('env', {})['OFICINA_ESTUDO_DIR'] = repo
cmd = f'"{repo}/scripts/atualizar.sh"'
starts = d.setdefault('hooks', {}).setdefault('SessionStart', [])
starts[:] = [g for g in starts if not any('oficina-estudos' in h.get('command', '') and 'atualizar' in h.get('command', '') for h in g.get('hooks', []))]
starts.append({'matcher': 'startup', 'hooks': [{'type': 'command', 'command': cmd, 'timeout': 30}]})
json.dump(d, open(p, 'w'), indent=2, ensure_ascii=False)
PY
echo "Skill linkada: $DESTINO -> $ORIGEM"
echo "Hook SessionStart registrado: git pull em $REPO a cada sessão; OFICINA_ESTUDO_DIR=$REPO"
