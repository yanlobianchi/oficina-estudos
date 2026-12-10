# Serviço de conciliação em Kotlin

> Trilha 3B · Status: ideia · Prática: código com testes sobre caso real

## Objetivo

Sair de "Kotlin (estudo)" para um projeto citável, num domínio que ele conhece (faturamento, conciliação e cobrança), sem usar dados da ZG.

## Escopo

- Spring Boot + Kotlin; coroutines para buscar extratos de duas fontes em paralelo.
- Regras de conciliação (casamento por chave, tolerância de valor, pendências) com testes Kotest e MockK.
- PostgreSQL com Testcontainers; eventos de divergência publicados no Kafka (ou SQS, ligando com 3A).
- Comparação curta no README: coroutines × Virtual Threads.

## Critério de pronto

Repositório público com CI verde, README com diagrama e decisão registrada em ADR.

## Notas de execução

(preencher durante o projeto)
