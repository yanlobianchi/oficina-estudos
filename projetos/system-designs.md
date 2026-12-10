# System designs para entrevista

> Trilhas 1 e EX · Status: ideia · Prática: diagramas C4 + ADRs, em inglês

## Sistemas

| Sistema | Pontos que treinam | Status |
| --- | --- | --- |
| Pagamentos (liquidação de sellers) | Idempotência, saga, outbox, conciliação, consistência | — |
| Feed de notícias | Fan-out na escrita × leitura, cache, ranking | — |
| Reservas (hotel ou ingresso) | Concorrência, locks, overbooking, consistência forte | — |
| ZG 2.0 recontado (sem dados da empresa) | CDC, multi-tenant, strangler fig, cell-based | — |

## Formato de cada um

Requisitos funcionais e não funcionais → estimativas → API → modelo de dados → diagrama C4 (contexto e contêineres) → diagrama de sequência do fluxo crítico → gargalos e trade-offs → 2 a 4 ADRs.

Diagramas podem ser feitos em Mermaid, draw.io ou Excalidraw e guardados nesta pasta.
