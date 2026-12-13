# Trilha 3A — Cloud: AWS primeiro, depois GCP e Azure

> Código: `3A` · Status: **ativa** (bloco A, semanas 1–10) · Prática: projeto de código com testes
> Base: Kubernetes, Docker, Helm, ArgoCD, Jenkins; nunca usou AWS; IaC só Ansible.

Caminho de arquitetura e desenvolvimento, não de operação. Códigos de prova mudam com frequência: confirmar a versão vigente no site da AWS antes de agendar.

## Etapas (AWS)

1. **Solutions Architect – Associate (≈ 3 meses):** VPC e rede, IAM, EC2/ASG, ELB, S3, RDS/Aurora, DynamoDB, SQS/SNS/EventBridge, Lambda, ECS/EKS, CloudWatch, Well-Architected.
2. **Pontes com o que ele já usa:** MSK (Kafka), DMS e CDC, EKS (Kubernetes), OpenSearch (Elasticsearch), ElastiCache (Redis).
3. **IaC:** Terraform (padrão de mercado) e AWS CDK em Java/Kotlin.
    - (novo 2026-12-12) Opcional: HashiCorp Terraform Associate (versão 004; 1 h, US$ 70,50, válida 2 anos) depois do CP-3A-06. Ver [radar](../mercado/radar.md).
4. **IA na AWS:** Bedrock (modelos, Knowledge Bases, Agents); SageMaker em nível de conceito. Certificação de IA generativa da AWS: avaliar depois da Associate.
    - (novo 2026-12-10) Bedrock AgentCore (conexões com ferramentas externas, custo por agente), IAM para agentes e Claude Managed Agents no Bedrock, lançados no re:Invent 2026. Ver [radar](../mercado/radar.md).
    - (novo 2026-12-10) Agent Toolkit for AWS: skills e guardrails para o agente de código trabalhar na AWS; testar com o Claude Code no projeto `aws-cdc-lab`.
5. **Opcional (6–12 meses):** Solutions Architect – Professional.

Plano já registrado no `carreira`: SAA-C03 primeiro (ou Developer – Associate DVA-C03); ~US$ 150; prova em português; preparação de 6–8 semanas com AWS Skill Builder, curso completo, simulados acima de ~80% e prática no Free Tier.

## Outras clouds (depois da AWS, pelo mapeamento)

| Conceito | AWS | GCP | Azure |
| --- | --- | --- | --- |
| Kubernetes gerenciado | EKS | GKE | AKS |
| Serverless | Lambda | Cloud Run / Cloud Functions | Azure Functions |
| Mensageria | SQS/SNS, MSK | Pub/Sub | Service Bus, Event Hubs |
| Relacional gerenciado | RDS/Aurora | Cloud SQL, AlloyDB | Azure SQL, Database for PostgreSQL |
| NoSQL | DynamoDB | Firestore, Bigtable | Cosmos DB |
| IA generativa | Bedrock | Vertex AI | Azure OpenAI / AI Foundry |

GCP para empresas de dados e IA; Azure para bancos, governo e grandes corporações (Montreal pediu Azure DevOps). Uma certificação de entrada em cada: Associate Cloud Engineer (GCP), AZ-204 (Azure) (revisar 2026-12-13: AZ-204 aposentada em 31/07/2026; a substituta citada é a AI-200 "Developing AI Cloud Solutions on Azure", focada em IA, RAG, vetores e AKS, em beta e com Python no guia segundo fonte não oficial; confirmar no Microsoft Learn quando chegar a vez de Azure. Ver [radar](../mercado/radar.md)).

## Recomendações

| Passo | Recurso |
| --- | --- |
| Vídeos | Curso SAA gratuito do freeCodeCamp (Andrew Brown); Be A Better Dev; AWS Events (re:Invent) |
| Documentação | AWS Skill Builder (simulado oficial); Well-Architected Framework; docs do Terraform |
| Artigos | AWS Architecture Blog; This Is My Architecture (vídeos da AWS) |

## Projeto

`cdc-consistency-lab` na AWS com Terraform (MSK, RDS, ECS ou EKS, SQS), teste de ponta a ponta e custo por hora documentado. Ver [`projetos/`](../projetos/).

## Checkpoints

- [ ] CP-3A-01 Conta AWS com IAM, MFA, alerta de orçamento e Free Tier configurados
- [ ] CP-3A-02 Rede: VPC, sub-redes, security groups, NAT, explicados num diagrama
- [ ] CP-3A-03 Mensageria: SQS, SNS e EventBridge num exemplo com testes
- [ ] CP-3A-04 Compute: serviço Java em ECS (Fargate) e Lambda
- [ ] CP-3A-05 Dados: RDS/Aurora, DynamoDB e S3 usados no lab
- [ ] CP-3A-06 Terraform: módulo do lab aplicado e destruído do zero
- [ ] CP-3A-07 `cdc-consistency-lab` rodando na AWS com teste de ponta a ponta
- [ ] CP-3A-08 Simulados oficiais acima de 80%
- [ ] CP-3A-09 Certificação Solutions Architect – Associate
- [ ] CP-3A-10 Bedrock usado em um projeto (liga com 2B)
- [ ] CP-3A-11 Mapeamento GCP e Azure + certificação de entrada em uma delas
