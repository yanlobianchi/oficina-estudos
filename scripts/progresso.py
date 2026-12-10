#!/usr/bin/env python3
"""Soma horas do registro e checkpoints das trilhas.

Uso:
  python3 scripts/progresso.py            # imprime o painel
  python3 scripts/progresso.py --escrever # também grava progresso.md
  python3 scripts/progresso.py --semana   # só o total da semana atual (para lembretes)

Lê registro/AAAA-MM.md (tabela: Data | Trilha | Passo | O que estudou | Horas | Checkpoint)
e trilhas/*.md (linhas "- [ ] CP-..." e "- [x] CP-...").
"""
from __future__ import annotations

import datetime as dt
import re
import sys
from collections import defaultdict
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
TRILHAS = RAIZ / "trilhas"
REGISTRO = RAIZ / "registro"
SAIDA = RAIZ / "progresso.md"

NOMES = {
    "EN": "Inglês",
    "1": "Arquitetura e distribuídos",
    "2A": "Agentes e harness",
    "2B": "Contexto para LLMs",
    "3A": "Cloud",
    "3B": "Kotlin e Go",
    "3C": "Bancos de dados",
    "EX": "Extras (entrevistas, lacunas)",
}
SUBCODIGOS = {"ENT": "EX", "MQ": "EX"}
CP_RE = re.compile(r"^\s*- \[( |x|X)\] (CP-([0-9A-Z]+)-\d+)\s+(.*)$")


def ler_checkpoints():
    por_trilha = defaultdict(lambda: {"feitos": 0, "total": 0, "proximo": None})
    for arq in sorted(TRILHAS.glob("*.md")):
        for linha in arq.read_text(encoding="utf-8").splitlines():
            m = CP_RE.match(linha)
            if not m:
                continue
            feito, cp_id, cod, texto = m.group(1).lower() == "x", m.group(2), m.group(3), m.group(4)
            item = por_trilha[cod]
            item["total"] += 1
            if feito:
                item["feitos"] += 1
            elif item["proximo"] is None:
                item["proximo"] = f"{cp_id} {texto.strip()}"
    return por_trilha


def ler_registro():
    linhas = []
    for arq in sorted(REGISTRO.glob("*.md")):
        for linha in arq.read_text(encoding="utf-8").splitlines():
            if not linha.startswith("|"):
                continue
            cols = [c.strip() for c in linha.strip().strip("|").split("|")]
            if len(cols) < 5 or not re.match(r"^\d{4}-\d{2}-\d{2}$", cols[0]):
                continue
            try:
                horas = float(cols[4].replace(",", ".").rstrip("h"))
            except ValueError:
                print(f"aviso: horas inválidas em {arq.name}: {linha}", file=sys.stderr)
                continue
            trilha = SUBCODIGOS.get(cols[1].upper(), cols[1].upper())
            linhas.append((dt.date.fromisoformat(cols[0]), trilha, horas))
    return linhas


def segunda(d: dt.date) -> dt.date:
    return d - dt.timedelta(days=d.weekday())


def painel(hoje: dt.date) -> str:
    cps = ler_checkpoints()
    reg = ler_registro()
    horas_trilha = defaultdict(float)
    horas_semana = defaultdict(lambda: defaultdict(float))
    for data, trilha, horas in reg:
        horas_trilha[trilha] += horas
        horas_semana[segunda(data)][trilha] += horas

    out = [
        "# Progresso",
        "",
        f"> Gerado por `scripts/progresso.py` em {hoje.isoformat()}. Não editar à mão.",
        "",
        "## Por trilha",
        "",
        "| Trilha | Checkpoints | Horas totais | Próximo checkpoint |",
        "| --- | --- | --- | --- |",
    ]
    for cod, nome in NOMES.items():
        c = cps.get(cod, {"feitos": 0, "total": 0, "proximo": None})
        out.append(
            f"| {cod} · {nome} | {c['feitos']}/{c['total']} | {horas_trilha.get(cod, 0):.1f} | {c['proximo'] or '—'} |"
        )
    total_cp = sum(c["feitos"] for c in cps.values())
    total_cp_max = sum(c["total"] for c in cps.values())
    out += ["", f"Total: {total_cp}/{total_cp_max} checkpoints · {sum(horas_trilha.values()):.1f} h estudadas.", ""]

    out += ["## Últimas semanas", "", "| Semana (seg) | Horas | Por trilha |", "| --- | --- | --- |"]
    semanas = sorted(horas_semana, reverse=True)[:8]
    if not semanas:
        out.append("| — | 0 | — |")
    for s in semanas:
        por = horas_semana[s]
        detalhe = ", ".join(f"{t} {h:.1f}" for t, h in sorted(por.items()))
        out.append(f"| {s.isoformat()} | {sum(por.values()):.1f} | {detalhe} |")
    out.append("")
    return "\n".join(out)


def main():
    hoje = dt.date.today()
    if "--semana" in sys.argv:
        reg = ler_registro()
        s = segunda(hoje)
        total = sum(h for d, _, h in reg if segunda(d) == s)
        print(f"Semana de {s.isoformat()}: {total:.1f} h")
        return
    texto = painel(hoje)
    print(texto)
    if "--escrever" in sys.argv:
        SAIDA.write_text(texto, encoding="utf-8")


if __name__ == "__main__":
    main()
