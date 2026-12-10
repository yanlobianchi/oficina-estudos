# Pedidos em vários bancos

> Trilha 3C · Status: ideia · Prática: código com testes

## Objetivo

Modelar o mesmo domínio (pedidos, itens, clientes, pagamentos) em PostgreSQL, MongoDB e DynamoDB, e levar os eventos para ClickHouse via Kafka, comparando modelagem e consultas.

## Escopo

- Cinco consultas de negócio fixas (ex.: pedidos do cliente no mês, itens mais vendidos, pedidos pendentes por status) implementadas nos três bancos, com testes (Testcontainers; DynamoDB Local).
- Pipeline Kafka → ClickHouse com materialized view para um painel de vendas.
- Texto final: como cada modelo muda conforme o padrão de acesso; quando escolher cada banco.

## Critério de pronto

Repositório com CI verde e o texto comparativo no README.
