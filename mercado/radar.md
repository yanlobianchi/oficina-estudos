# Radar de mercado

> Uma pequena pesquisa por sessão (2 a 4 buscas), rodando entre as trilhas para não repetir tema. Cada sinal tem fonte, impacto nas trilhas e decisão.
> Decisão: **aplicado** (mudança pequena feita direto, marcada "(novo AAAA-MM-DD)" na trilha) · **proposto** (mudança estrutural: espera o Yan) · **observar** · **descartado**.
> Mais recente no topo.

## 2026-12-13 · lembrete da manhã

Buscas: certificação de entrada em Azure (3A, lacuna Azure/AKS da Lyncas e CWI); mudanças nas certificações MongoDB (3C).

| Sinal | Fonte | Impacto | Decisão |
| --- | --- | --- | --- |
| AZ-204 (Azure Developer Associate) aposentada em 31/07/2026, já não pode ser feita. Substituta citada: AI-200 "Developing AI Cloud Solutions on Azure" (Azure AI Cloud Developer Associate), com RAG, busca vetorial (Cosmos DB, pgvector), Container Apps/KEDA e AKS; em beta e com Python no guia (fonte não oficial) | [Microsoft Learn](https://learn.microsoft.com/en-us/credentials/retired-certification-exams), [dev.to, 23/06/2026](https://dev.to/lovelacecoding/bye-az-204-hello-ai-200-what-you-need-to-know-about-the-new-azure-developer-certification-2lo) | 3A: a certificação de entrada em Azure citada na trilha não existe mais; Azure segue no bloco E | aplicado (marcado "revisar" na trilha) |
| MongoDB alinhou as trilhas de certificação a Skill Badges (Associate Data Modeler, Database Administrator, Atlas Administrator); concluir a trilha dá 50% de desconto na prova | [MongoDB blog, 18/08/2026](https://www.mongodb.com/company/blog/news/introducing-a-more-connected-flexible-path-to-certifications) | 3C (bloco D): fazer a trilha completa antes de pagar a prova opcional; formato da Associate Developer não confirmado (página não renderizou) | observar |

Próxima sessão: microfrontends (CWI) e DB2/Cucumber (Spread); DynamoDB (3C).

## 2026-12-12 · check-in da noite

Buscas: Go 1.26 (3B); mudanças no formato de entrevista de system design em 2026 (EX).

| Sinal | Fonte | Impacto | Decisão |
| --- | --- | --- | --- |
| Go 1.26 (fev/2026): `new()` aceita expressão, Green Tea GC ligado por padrão (10–40% menos overhead de GC), generics com restrição autorreferente, `go fix` reescrito com modernizers, cgo ~30% mais rápido, `errors.AsType` genérico | [go.dev](https://go.dev/doc/go1.26) | 3B (Go fica no bloco E): versão de referência quando começar | aplicado (versão de referência na trilha) |
| Entrevistas de system design em 2026 cobram desenho com IA (LLM, RAG, vector store), custo por requisição e pensamento operacional (observabilidade, deploy, rollback); o roteiro de 7 passos continua, com mais profundidade. Fonte única e promocional | [DesignGurus, 04/05/2026](https://designgurus.substack.com/p/system-design-interviews-changed) | EX: acrescentar custo, operação e IA aos pontos de fala de cada design | aplicado |

Próxima sessão: lacunas das vagas de 11–12/12 (Azure/AKS da Lyncas e CWI, microfrontends da CWI, DB2/Cucumber da Spread); MongoDB/DynamoDB (3C).

## 2026-12-12 · lembrete da manhã

Buscas: versão e formato da AWS Solutions Architect – Associate (3A); Terraform e certificação Terraform Associate (3A).

| Sinal | Fonte | Impacto | Decisão |
| --- | --- | --- | --- |
| Página oficial da SAA (atualizada em 08/12/2026): 130 min, 65 questões (múltipla escolha ou múltipla resposta), US$ 150; única mudança anunciada é a retirada da prova em italiano após 31/12/2026 | [AWS Certification](https://aws.amazon.com/certification/certified-solutions-architect-associate/) | 3A: plano do bloco A segue igual; nada muda para a prova em português | observar |
| HashiCorp Terraform Associate: prova online de 1 h, múltipla escolha, US$ 70,50, validade de 2 anos; há tutorial de preparação da versão 004 | [HashiCorp](https://developer.hashicorp.com/certifications/terraform-associate), [tutorial 004](https://developer.hashicorp.com/terraform/tutorials/certification-004) | 3A etapa 3: certificação barata que fecha a lacuna de Terraform (CI&T, Visa) | aplicado (opcional na etapa 3) |

Próxima sessão: Go 1.26 e vagas Go no Brasil (3B); lacunas das vagas de 11/12 (Azure/AKS da Lyncas, DB2/Cucumber da Spread); system design para entrevista (EX).

## 2026-12-11 · check-in da noite

Buscas: Kotlin 2.3 e Spring Boot 4 com Kotlin (3B); versão atual do pgvector (3C/2B).

| Sinal | Fonte | Impacto | Decisão |
| --- | --- | --- | --- |
| Spring Boot 4.1 (10/06/2026) sobe o baseline de Kotlin para 2.3 (suporte a Java 25); Java continua JDK 17. Spring Boot 4 trouxe null safety via JSpecify traduzida para nulabilidade do Kotlin, módulo `spring-boot-kotlinx-serialization-json`, `BeanRegistrarDsl` e propagação de contexto em coroutines | [Spring blog](https://spring.io/blog/2025/12/18/next-level-kotlin-support-in-spring-boot-4/), [InfoQ](https://www.infoq.com/news/2026/06/spring-boot-4-1/) | 3B etapa 3 e CP-3B-03: projeto Kotlin já nasce em Spring Boot 4.1 + Kotlin 2.3 | aplicado |
| Kotlin 2.3.0 (dez/2025): checker de valor de retorno não usado, backing fields explícitos, Java 25 | [JetBrains](https://blog.jetbrains.com/kotlin/2025/12/kotlin-2-3-0-released/) | 3B: versão de referência para os estudos | aplicado (junto com o sinal acima) |
| pgvector segue na linha 0.8.x (última listada pela EDB: 0.8.7, 02/10/2026); não há 0.9 | [EDB release notes](https://www.enterprisedb.com/docs/pg_extensions/pgvector/rel_notes/) | 2B: nada muda; usar a 0.8.x mais recente no `toolkit-rag` | observar |

Próxima sessão: Go 1.26 e vagas Go no Brasil (3B); Terraform e certificação SAA-C03 (3A); checar lacunas das vagas de 11/12 (Azure/AKS da Lyncas, DB2/Cucumber da Spread).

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
