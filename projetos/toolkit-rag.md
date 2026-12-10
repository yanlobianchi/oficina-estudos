# Toolkit de desenvolvimento + RAG + evals

> Trilhas 2A e 2B · Status: ideia · Prática: aplicação feita com o Claude

## Objetivo

Dar ao toolkit de desenvolvimento com agentes uma base de contexto recuperável (docs, ADRs, padrões do time) e medir se isso melhora as respostas, que é o "LLM em produto" que as vagas pedem.

## Escopo

1. Conjunto de evals de uma skill do toolkit, com linha de base.
2. Ingestão de docs e ADRs em pgvector com Spring AI (chunking por estrutura, metadados).
3. Servidor MCP em Java/Spring Boot expondo `buscar_contexto`.
4. Busca híbrida + reranking; evals de recuperação (Ragas) e de tarefa (antes × depois).
5. Opcional: índice atualizado por CDC + Kafka; Bedrock como provedor (liga com 3A).

## Critério de pronto

Evals mostram o efeito (positivo ou não) com números; README com arquitetura e como reproduzir. Atenção à autoria: só o que ele construir aqui entra como dele.

## Notas de execução

(preencher durante o projeto)
