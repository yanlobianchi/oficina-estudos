# Trilha EX — Extras: entrevistas e lacunas pontuais

> Código: `EX` (subcódigos no registro: `ENT` entrevista e system design, `MQ` mensageria) · Status: **ativa** (system design para entrevista)
> Inglês saiu daqui em 2026-12-10 e virou a trilha própria [`EN`](en-ingles.md), a prioridade nº 1. O treino de entrevista em inglês acontece nas aulas por voz da trilha EN; aqui fica o conteúdo técnico da entrevista.
> Material que já existe no `carreira`: `entrevistas/cdc-debezium.md`, `entrevistas/camunda-8.md`.

## Entrevista e system design

- Formato: requisitos → estimativas → API → dados → arquitetura → gargalos → trade-offs.
- Em cada design, falar também de custo por requisição, operação (observabilidade, deploy, rollback, on-call) e onde entra IA (LLM, RAG, vector store) quando fizer sentido: são critérios cobrados em 2026 (novo 2026-12-12).
- Fonte: *System Design Interview* vol. 1 e 2; ByteByteGo; simulações com o Claude (ele responde, o Claude avalia e sugere versão melhor). Os designs prontos viram assunto das aulas de inglês (formato "entrevista").

## Lacunas pontuais

| Tema | Vagas | Plano |
| --- | --- | --- |
| RabbitMQ | DBC, MJV, Zallpy | 1 semana: exchanges, filas, DLX, confirmações; comparar com Kafka num exemplo com testes |
| Camunda 8 | Zallpy | Roteiro de 5 dias em `carreira/entrevistas/camunda-8.md` e projeto `camunda-glosa-lab` |
| Datadog / Dynatrace | QuintoAndar, FCamara, Sicredi | Comparar com SigNoz/Elastic APM; trial do Datadog com o lab |
| GitLab CI / SonarQube | MagaluPay | Pipeline do lab no GitLab CI com quality gate |

## Checkpoints

- [ ] CP-EX-01 Cinco system designs completos (diagrama + pontos de fala) prontos para entrevista
- [ ] CP-EX-02 RabbitMQ: exemplo com DLX e testes, comparado com Kafka
- [ ] CP-EX-03 Camunda 8: `camunda-glosa-lab` publicado
- [ ] CP-EX-04 Pipeline do lab no GitLab CI com quality gate (SonarQube)
