# Trilha 3C — Bancos de dados

> Código: `3C` · Status: bloco D (semanas 12–16); DynamoDB junto da AWS · Prática: projeto de código com testes
> Base: domina SQL, PostgreSQL, Elasticsearch (como DW) e Redis; MySQL fora da ZG; MongoDB só no treinamento; avaliou ClickHouse para OLAP sem operar.

No [DB-Engines](https://db-engines.com/), Oracle, MySQL, SQL Server, PostgreSQL e MongoDB lideram; relacionais somam cerca de 70% da popularidade ([por categoria, nov/2026](https://db-engines.com/en/ranking_categories)). O foco é o que cada motor faz de diferente: armazenamento, concorrência, índices, replicação e tuning.

| Banco | Tipo | Por que | Foco | Prioridade |
| --- | --- | --- | --- | --- |
| PostgreSQL (aprofundar) | Relacional | Base de quase tudo, inclusive pgvector | MVCC e VACUUM, EXPLAIN ANALYZE, índices (B-tree, GIN, GiST, BRIN), particionamento, replicação lógica | Alta |
| Oracle | Relacional | Nº 1; bancos, governo, concursos | Instância, SGA/PGA, tablespaces, redo/undo, PL/SQL, otimizador e hints, AWR, particionamento, RAC e Data Guard (conceito) | Alta se concurso; senão depois |
| MySQL | Relacional | Nº 2; produto digital | InnoDB, isolamento e locking vs. Postgres, replicação | Média |
| SQL Server | Relacional | Corporações e Azure | T-SQL, índices clusterizados, Query Store | Baixa |
| MongoDB | Documento | Líder NoSQL; 5 vagas pediram | Modelagem por acesso, aggregation, índices compostos, sharding, replica sets; certificação Associate Developer | Alta |
| DynamoDB | Chave-valor/documento | Padrão AWS | Single-table design, GSIs, capacidade, Streams | Alta (com 3A) |
| Cassandra / ScyllaDB | Wide-column | Escrita massiva | Modelagem query-first, partition e clustering key, consistência ajustável, compaction, tombstones | Média |
| ClickHouse | Colunar/OLAP | Analytics em tempo real | MergeTree, ORDER BY como índice, materialized views, ingestão do Kafka | Média |
| Neo4j | Grafo | GraphRAG (2B) | Cypher, modelagem de grafo | Média (com 2B) |
| CockroachDB, YugabyteDB, TiDB | SQL distribuído | Escala global | Consenso e transação distribuída | Baixa (liga com 1) |

## Recomendações

| Passo | Recurso |
| --- | --- |
| Vídeos | Aulas do CMU Database Group (Andy Pavlo); Hussein Nasser; MongoDB University; DataStax Academy (Cassandra); canal do ClickHouse |
| Documentação | Docs oficiais de cada banco; Use The Index, Luke |
| Livros | Database Internals (Petrov) |

## Projeto

Mesmo domínio (pedidos) modelado em Postgres, MongoDB e DynamoDB, com testes de consulta, e pipeline Kafka → ClickHouse para analytics, com texto comparando modelagem, consultas e desempenho.

## Checkpoints

- [ ] CP-3C-01 Postgres: lab de MVCC, VACUUM e EXPLAIN ANALYZE com índices diferentes
- [ ] CP-3C-02 MongoDB: modelagem do domínio de pedidos + aggregation pipeline com testes
- [ ] CP-3C-03 DynamoDB: single-table design do mesmo domínio
- [ ] CP-3C-04 Certificação MongoDB Associate Developer (opcional)
- [ ] CP-3C-05 Pipeline Kafka → ClickHouse com materialized view
- [ ] CP-3C-06 Cassandra: modelagem query-first e teste de consistência
- [ ] CP-3C-07 Oracle: arquitetura e PL/SQL básico (se houver concurso ou vaga)
- [ ] CP-3C-08 Texto comparando os modelos do projeto
