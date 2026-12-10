# Trilha 2A — Desenvolvimento com IA e agentes

> Código: `2A` · Status: reforço (ele já domina harness e loop engineering com Claude Code) · Prática: aplicação feita com o Claude
> Foco agora: evals de agentes, SDKs de agentes e "LLM em produto".

Os termos formam uma pilha: o agente é um modelo chamando ferramentas em loop; **harness** é tudo que se constrói em volta do modelo (prompts, ferramentas, políticas de contexto, hooks, sandbox, subagentes, feedback, recuperação de erro); **loop engineering** é desenhar os ciclos (agente, verificação maker × checker, loops por evento) que levam o agente ao fim da tarefa com pouca intervenção humana. Os nomes "harness engineering" e "loop engineering" se firmaram em 2026: acompanhar os autores em vez de buscar livro.

## Conceitos e por onde começar

| Conceito | O que é | Por onde começar |
| --- | --- | --- |
| Agente e agent loop | Modelo + ferramentas num ciclo agir → observar → decidir | [Building effective agents](https://www.anthropic.com/engineering/building-effective-agents) (Anthropic) |
| Context engineering | O que entra na janela de contexto a cada passo | Posts de engenharia da Anthropic e da LangChain |
| Harness engineering | Tudo em volta do modelo | [Martin Fowler](https://martinfowler.com/articles/harness-engineering.html), [Addy Osmani](https://addyosmani.com/blog/agent-harness-engineering/), [LangChain](https://www.langchain.com/blog/the-anatomy-of-an-agent-harness) |
| Loop engineering | Loops de agente, de verificação e por evento | [Addy Osmani](https://addyosmani.com/blog/loop-engineering/), [IBM](https://www.ibm.com/think/topics/loop-engineering), [LangChain](https://www.langchain.com/blog/the-art-of-loop-engineering), curso "Loop Engineering with LangChain Deep Agents" (DeepLearning.AI) |
| Agentic / assisted development | Times usando agentes de código no fluxo real | Docs do Claude Code; experiência da OpenAI no artigo do Fowler |
| Agentes autônomos e multiagente | Longa duração, orquestrador + subagentes | LangGraph / Deep Agents, Claude Agent SDK, OpenAI Agents SDK |
| Harnesses e sandboxes prontos (novo 2026-12-10) | Harness open source montado e sandbox com políticas para agentes | Strands harness e Strands Box (AWS, re:Invent 2026): comparar com o harness do toolkit dele |
| Protocolos | MCP e A2A | Especificação oficial do MCP |
| Avaliação e segurança | Evals, guardrails, prompt injection, permissões | "Demystifying evals for AI agents" (Anthropic); OWASP Top 10 para LLM |

## Etapas

1. Base: tokens, contexto, tool calling, structured output, custo e latência, chamando a API direto.
2. Agente do zero sem framework, em Java ou Kotlin, com 3 ferramentas.
3. Harness: evoluir o harness de um agente de código (instruções, linters e testes estruturais como feedback, hooks, subagentes revisores).
4. Loops: verificação (um gera, outro confere) e loop por evento (cron, webhook).
5. Produção: evals, traces por passo, custo, segurança e governança.

## Recomendações

| Passo | Recurso |
| --- | --- |
| Vídeos | Canal da Anthropic; cursos curtos da DeepLearning.AI (agentes, LangGraph, Deep Agents); IBM Technology (loop engineering); [Curso Completo de LangChain para Iniciantes](https://www.youtube.com/playlist?list=PLZibr6lRx3W9KD-hTt2LyQOSLgsj5xWT1) (Gustavo Sacchi, 20 vídeos, em português; indicado pelo Yan, novo 2026-12-10) |
| Documentação | Claude Code; Claude Agent SDK; especificação do MCP; LangGraph |
| Artigos | Fowler, Addy Osmani e LangChain (links acima); blog de engenharia da Anthropic |

## Projeto

Com o Claude: subagente revisor + conjunto de evals para o toolkit de desenvolvimento, medindo taxa de acerto antes e depois. Depois: agente issue → PR num repositório Java → testes → agente revisor, com evals da taxa de PRs aceitos.

## Checkpoints

- [ ] CP-2A-01 Agent loop do zero (sem framework) em Java ou Kotlin com 3 ferramentas
- [ ] CP-2A-02 Conjunto de evals para uma skill do toolkit, com linha de base medida
- [ ] CP-2A-03 Subagente revisor (maker × checker) no toolkit, com evals antes e depois
- [ ] CP-2A-04 Loop por evento (cron ou webhook) rodando uma tarefa real
- [ ] CP-2A-05 Agente com um SDK (Claude Agent SDK ou LangGraph) e traces por passo
- [ ] CP-2A-06 Agente issue → PR → revisão em repositório Java, com métrica de aceitação
- [ ] CP-2A-07 Revisão de segurança: prompt injection, permissões e sandbox no toolkit
