# Oficina de estudos — Yan Lo Bianco

Guia de estudos vivo: trilhas, recomendações, checkpoints, registro diário e projetos de estudo. Funciona em qualquer lugar onde haja um agente com acesso ao repositório (Claude Code no computador, sessão na nuvem, tarefas agendadas) e também lido direto no GitHub.

A skill [`oficina-estudo`](.claude/skills/oficina-estudo/SKILL.md) conduz cada sessão: registra o que foi estudado, marca checkpoints, sugere o próximo passo, faz uma pequena pesquisa de mercado e evolui as trilhas e a própria skill.

## Mapa do repositório

| Caminho | O que tem |
| --- | --- |
| [`prioridades.md`](prioridades.md) | O que estudar agora e por quê (lacunas das vagas, ordem da recolocação) |
| [`metodo.md`](metodo.md) | Como eu estudo: vídeos → documentação → artigos → prática |
| [`trilhas/`](trilhas/) | Uma trilha por arquivo: etapas, recomendações, projeto e checkpoints |
| [`progresso.md`](progresso.md) | Painel: checkpoints feitos, horas por trilha, trilhas ativas |
| [`registro/`](registro/) | Registro diário por mês (`AAAA-MM.md`) |
| [`projetos/`](projetos/) | Projetos de estudo: lista, status e especificação de cada um |
| [`ingles/`](ingles/) | Professor de inglês (instruções), erros recorrentes, vocabulário e registro das aulas por voz |
| [`mercado/radar.md`](mercado/radar.md) | Pesquisa de mercado feita a cada sessão e o que virou mudança |
| [`CHANGELOG.md`](CHANGELOG.md) | Como o guia e a skill evoluíram |
| [`scripts/progresso.py`](scripts/progresso.py) | Soma horas e checkpoints (`python3 scripts/progresso.py`) |

## Trilhas

| Código | Trilha | Arquivo |
| --- | --- | --- |
| EN | **Inglês (prioridade nº 1)**: aula diária de conversação por voz com o Claude | [`trilhas/en-ingles.md`](trilhas/en-ingles.md) |
| 1 | Arquitetura e sistemas distribuídos | [`trilhas/1-arquitetura.md`](trilhas/1-arquitetura.md) |
| 2A | Desenvolvimento com IA e agentes (harness, loop engineering) | [`trilhas/2a-agentes.md`](trilhas/2a-agentes.md) |
| 2B | Contexto para LLMs (RAG, vetores, grafos, MCP) | [`trilhas/2b-contexto-llm.md`](trilhas/2b-contexto-llm.md) |
| 3A | Cloud: AWS primeiro, depois GCP e Azure | [`trilhas/3a-cloud.md`](trilhas/3a-cloud.md) |
| 3B | Linguagens: Kotlin e Go | [`trilhas/3b-linguagens.md`](trilhas/3b-linguagens.md) |
| 3C | Bancos de dados | [`trilhas/3c-bancos.md`](trilhas/3c-bancos.md) |
| EX | Extras: entrevistas, RabbitMQ, Camunda | [`trilhas/ex-extras.md`](trilhas/ex-extras.md) |

## Como usar

- **Com o Claude (Claude Code ou sessão na nuvem):** abra o repositório e diga, por exemplo, "estudei 1h30 de SQS e SNS hoje" ou "o que estudo agora?". A skill `oficina-estudo` carrega sozinha a partir de `.claude/skills/`.
- **Em outro projeto ou computador:** instale a skill em `~/.claude/skills/`. Windows (PowerShell): `git clone https://github.com/yanlobianchi/oficina-estudos "$HOME\oficina-estudos"; & "$HOME\oficina-estudos\scripts\instalar.ps1"`. Linux/macOS: `scripts/instalar.sh`. Os instaladores criam um **link** da skill para o clone (mudança no repo vale na hora) e registram um hook `SessionStart` que dá `git pull` no clone a cada sessão.
- **Lembretes diários:** tarefas agendadas no Claude usam esta skill: 08:43 foco do dia, 18:41 aula de inglês por voz, 21:17 check-in (horário de Brasília). Responda na conversa do lembrete; na aula, toque no ícone do modo de voz.
- **Sem agente:** edite os arquivos à mão; o formato está descrito no topo de cada um.

Plano original também publicado como doc: [Trilhas de estudo — Yan Lo Bianco](https://claude.ai/artifact/9f65NcanTqxuyM5fTcnEHs) (retrato de 2026-12-10; a fonte da verdade é este repositório).

Relação com o repositório `carreira`: lá ficam currículo, vagas e o mapa de competências. Quando um checkpoint muda o nível de uma competência (de "estudo" para "praticou"), a skill atualiza `carreira/memoria/competencias.md` também.
