# Radar de mercado

> Uma pequena pesquisa por sessão (2 a 4 buscas), rodando entre as trilhas para não repetir tema. Cada sinal tem fonte, impacto nas trilhas e decisão.
> Decisão: **aplicado** (mudança pequena feita direto, marcada "(novo AAAA-MM-DD)" na trilha) · **proposto** (mudança estrutural: espera o Yan) · **observar** · **descartado**.
> Mais recente no topo.

## 2026-12-10 · sessão de criação do repositório

Buscas: re:Invent 2026 (3A, 2A); Spring AI 2.0 e MCP (2B); requisitos e salários de back-end sênior no Brasil (prioridades).

| Sinal | Fonte | Impacto | Decisão |
| --- | --- | --- | --- |
| re:Invent 2026 (30/11 a 04/12) focou em agentes: Bedrock AgentCore ganhou conexões com ferramentas externas, visibilidade de custo e pagamentos; IAM para agentes (identidade própria por agente); Claude Managed Agents no Bedrock (preview); Bedrock Gateway com roteamento | [About Amazon](https://www.aboutamazon.com/news/aws/aws-re-invent-2026-ai-news-updates), [Forrester](https://www.forrester.com/blogs/aws-reinvent-2026-aws-is-building-for-an-agentic-future/) | 3A etapa 4 (IA na AWS) passa a citar AgentCore e IAM para agentes; liga com o ângulo dele de "IA com segurança" | aplicado |
| AWS lançou Strands harness (harness open source de agente em Python/TypeScript) e Strands Box (sandbox com políticas para agentes) | [AWS News Blog](https://aws.amazon.com/blogs/aws/aws-builds-new-paths-from-idea-to-app-for-developers/) | 2A: referência concreta de harness e sandbox para comparar com o toolkit dele | aplicado |
| Agent Toolkit for AWS (skills e guardrails para o agente de código usar AWS) e Kiro Crew (workspace persistente de agentes por time) | [AWS News Blog](https://aws.amazon.com/blogs/aws/aws-builds-new-paths-from-idea-to-app-for-developers/) | 3A: usar o Agent Toolkit com o Claude Code no projeto `aws-cdc-lab` | aplicado |
| AWS criou a competência "Forward Deployed Engineering" para parceiros | [About Amazon](https://www.aboutamazon.com/news/aws/aws-re-invent-2026-ai-news-updates) | Reforça o interesse dele em vagas de FDE; certificação AWS ganha peso para esse caminho | observar |
| Spring AI 2.0 GA (jun/2026) com MCP Java SDK 1.0, ferramentas por anotação (`@McpTool`) e servidores MCP sem estado | [Spring blog](https://spring.io/blog/2026/06/12/spring-ai-2-0-0-GA-available-now/), [docs MCP do Spring AI](https://docs.spring.io/spring-ai/reference/api/mcp/mcp-overview.html) | 2B e projeto `toolkit-rag`: usar Spring AI 2.x; os MCPs dele em Java podem migrar para o SDK 1.0 | aplicado |
| Faixa salarial de back-end sênior no Brasil em 2026: R$ 15 mil a R$ 28 mil (CLT) e R$ 20 mil a R$ 38 mil (PJ), segundo o DevVagas | [DevVagas](https://www.devvagas.com.br/vagas/senior) | Referência para negociação; fonte única, conferir com outra | observar |

Próxima sessão: rodar para 3B (Kotlin 2.x, Go) e 3C (MongoDB, pgvector); checar se vagas novas do `carreira` trazem lacuna não mapeada.
