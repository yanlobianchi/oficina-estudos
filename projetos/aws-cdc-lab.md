# `cdc-consistency-lab` na AWS

> Trilha 3A · Status: ideia · Prática: código + Terraform com teste de ponta a ponta

## Objetivo

Portar o laboratório público `cdc-consistency-lab` (Java 21, Gradle, Kafka Streams, Debezium, PostgreSQL) para a AWS, provando na prática os serviços que as vagas pedem.

## Escopo

- Terraform: VPC, sub-redes, security groups, RDS PostgreSQL (replicação lógica ligada), MSK (ou MSK Serverless), ECS Fargate para os serviços, SQS para uma saída de eventos, S3 para artefatos.
- Debezium via MSK Connect ou contêiner no ECS.
- Teste de ponta a ponta rodando contra o ambiente (ou LocalStack para a parte de SQS/S3 no CI).
- README com diagrama, custo estimado por hora e comandos para subir e destruir.

## Critério de pronto

Ambiente sobe e desce com um comando; teste de ponta a ponta verde; custo documentado; diagrama no README.

## Notas de execução

(preencher durante o projeto: decisões, problemas, links de commits)
