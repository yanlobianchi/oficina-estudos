# Trilha 1 — Arquitetura e sistemas distribuídos

> Código: `1` · Status: em espera (agora entra só como system design de entrevista, ver EX) · Prática: diagramas + ADRs
> Base que ele já tem: Kafka, CDC/Debezium, Outbox, Saga (coreografia e orquestrador próprio), idempotência, hexagonal, Strangler Fig, multi-tenant, cell-based, bulkhead, SLOs.

Objetivo: sair de "domina" para "ensina e decide": teoria que sustenta as decisões, padrões avançados e comunicação de arquitetura (o que separa sênior de staff/arquiteto).

## Etapas

1. **Fundamentos teóricos de dados distribuídos**: replicação, particionamento, transações, consenso (DDIA, 2ª ed.); modelos de consistência (linearizabilidade, causal, eventual), CAP e PACELC, relógios lógicos e vetoriais; Raft e noção de Paxos.
2. **Integração e consistência entre serviços**: sagas orquestradas vs. coreografadas, Outbox, deduplicação, exactly-once no Kafka e seus limites; event sourcing e CQRS (quando vale e quando vira dívida); workflows duráveis (Temporal, Camunda).
3. **Confiabilidade e operação**: SLI/SLO/error budget (livro SRE do Google); timeouts, retries com backoff e jitter, circuit breaker, backpressure, load shedding; OpenTelemetry.
4. **Arquitetura de software e decisão**: *Fundamentals of Software Architecture* e *Software Architecture: The Hard Parts* (Richards e Ford); DDD estratégico; *Building Microservices* (Newman); monólito modular vs. microsserviços; fitness functions.
5. **Comunicar arquitetura**: ADRs, modelo C4, RFCs; system design no formato de entrevista (*System Design Interview* vol. 1 e 2, Alex Xu).

## Recomendações

| Passo | Recurso |
| --- | --- |
| Vídeos | Aulas de sistemas distribuídos do Martin Kleppmann (Cambridge); MIT 6.5840 (antigo 6.824); ByteByteGo; Hussein Nasser; Full Cycle e Elemar Jr (português) |
| Documentação | c4model.com; adr.github.io; docs do Temporal |
| Artigos | martinfowler.com (microsserviços, sagas, ADR); blogs de engenharia de Netflix, Uber e Shopify; paper do Raft ("In Search of an Understandable Consensus Algorithm") |
| Livros | DDIA 2ª ed.; Fundamentals of Software Architecture; The Hard Parts; Building Microservices; SRE (Google); System Design Interview 1 e 2 |

## Projeto

Diagramas C4 + ADRs de três sistemas clássicos (pagamentos, feed, reservas) e a arquitetura-alvo do ZG 2.0 recontada sem dados da empresa, em inglês, para entrevista. Opcional de código: pedidos com saga no Temporal, outbox para Kafka, idempotência e SLOs. Ver [`projetos/`](../projetos/).

## Checkpoints

- [ ] CP-1-01 Ler os capítulos de replicação, particionamento e transações do DDIA
- [ ] CP-1-02 Explicar CAP, PACELC e modelos de consistência com um exemplo próprio
- [ ] CP-1-03 Diagrama + ADR: saga orquestrada vs. coreografada para um fluxo de pagamento
- [ ] CP-1-04 Diagrama C4 (contexto, contêiner, componente) do ZG 2.0 recontado, em inglês
- [ ] CP-1-05 Definir SLIs, SLOs e error budget para um serviço fictício
- [ ] CP-1-06 Três system designs completos (pagamentos, feed, reservas) com C4 + ADRs
- [ ] CP-1-07 Simular uma entrevista de system design de 45 min em inglês
