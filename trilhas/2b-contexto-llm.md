# Trilha 2B — Contexto para LLMs: RAG, bancos vetoriais e grafos

> Código: `2B` · Status: bloco C (semanas 8–14) · Prática: aplicação feita com o Claude
> Base: domina MCP próprio em Java/Spring Boot; RAG, embeddings e bancos vetoriais só em estudo (lacuna em Zallpy, QuintoAndar, FullStack).

RAG é só uma peça. Em 2026 o tema maior é context engineering: o que é recuperado, como se confia nisso e o que chega ao modelo ([Atlan](https://atlan.com/know/context-engineering-vs-rag/)).

## Camadas

| Camada | O que estudar | Ferramentas |
| --- | --- | --- |
| Fundamentos | Embeddings, similaridade, chunking (fixo, semântico, por estrutura), metadados | Embeddings da OpenAI, Voyage, Cohere; sentence-transformers |
| RAG clássico | Ingestão → índice → recuperação → geração; citações | — |
| RAG avançado | Busca híbrida (BM25 + vetor), reranking, query rewriting, HyDE, parent-document, contextual retrieval | Cohere Rerank, cross-encoders |
| Bancos vetoriais | HNSW e IVF, filtros, recall × latência × custo | **pgvector** (começar aqui), Elasticsearch/OpenSearch vector, Qdrant, Weaviate, Milvus, Pinecone |
| GraphRAG | Grafo de conhecimento + vetor para perguntas sobre relações | Neo4j, Amazon Neptune, Microsoft GraphRAG |
| Agentic RAG | Recuperação como ferramenta do agente | LangGraph, LlamaIndex agents |
| Frameworks | Orquestração | LangChain + LangGraph, LlamaIndex, **Spring AI 2.x** (GA em jun/2026, MCP Java SDK 1.0, `@McpTool`, servidores MCP sem estado; novo 2026-12-10), **LangChain4j**, Haystack |
| Contexto via protocolo | Expor bases por MCP | SDKs de MCP |
| Avaliação | Recall/precisão de recuperação, fidelidade, conjunto dourado | Ragas, DeepEval, LangSmith |
| Dados em tempo real | Índice atualizado por eventos | CDC + Kafka alimentando embeddings |

## Etapas

1. Semanas 1–2: RAG básico com Spring AI ou LangChain4j + pgvector sobre documentação real.
2. Semanas 3–4: busca híbrida e reranking; medir com Ragas.
3. Semanas 5–6: o mesmo pipeline em Python com LangChain/LangGraph ou LlamaIndex.
4. Semanas 7–8: GraphRAG com Neo4j e servidor MCP expondo a base ao agente da 2A.

## Recomendações

| Passo | Recurso |
| --- | --- |
| Vídeos | DeepLearning.AI (RAG, avaliação de RAG, knowledge graphs para RAG); canais da LangChain e da LlamaIndex |
| Documentação | Spring AI, LangChain4j, pgvector, Ragas, Amazon Bedrock Knowledge Bases |
| Artigos | Contextual retrieval (Anthropic); [GraphRAG vs Vector RAG](https://pub.towardsai.net/graphrag-vs-vectorless-rag-vs-vector-rag-a-2026-guide-to-advanced-context-engineering-e8e9264cab38) |

## Projeto

Com o Claude: o toolkit de desenvolvimento consultando uma base RAG das docs e ADRs (pgvector + Spring AI), exposta por um MCP próprio, com evals de recuperação. Versão vitrine: "RAG em tempo real" (CDC via Kafka atualizando embeddings no pgvector, agente consultando por MCP, painel de evals).

## Checkpoints

- [ ] CP-2B-01 RAG básico com Spring AI ou LangChain4j + pgvector
- [ ] CP-2B-02 Conjunto dourado de perguntas e medição com Ragas
- [ ] CP-2B-03 Busca híbrida + reranking com ganho medido
- [ ] CP-2B-04 Mesmo pipeline em Python (LangChain/LangGraph ou LlamaIndex)
- [ ] CP-2B-05 Base RAG exposta por MCP e usada pelo toolkit
- [ ] CP-2B-06 RAG na AWS com Bedrock (Knowledge Bases ou modelos via API)
- [ ] CP-2B-07 GraphRAG com Neo4j respondendo perguntas de relação
- [ ] CP-2B-08 Índice atualizado em tempo real por CDC + Kafka
