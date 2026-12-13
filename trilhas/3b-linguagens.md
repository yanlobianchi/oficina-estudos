# Trilha 3B — Linguagens: Kotlin e Go

> Código: `3B` · Status: Kotlin no bloco B (semana 4); Go depois da recolocação · Prática: projeto de código com testes
> Base: domina Java (11 → 17 → 21) e Groovy; JavaScript/TypeScript; Kotlin só estudo; Go nunca usou; Python só scripts.

Kotlin primeiro: ponte mais curta a partir do Java e comum em back-end JVM no Brasil (fintechs, bancos digitais; iFood, Airbnb, QuintoAndar). Go depois, para infraestrutura, plataforma e alta concorrência (Visa).

## Kotlin (8–10 semanas)

1. Linguagem: null safety, data e sealed classes, extension functions, funções de escopo, coleções e sequences. Kotlin Koans, docs oficiais, *Kotlin in Action* (2ª ed.).
2. Coroutines e Flow; comparar com Virtual Threads do Java 21+ (pergunta comum em entrevista).
3. Back-end: Spring Boot com Kotlin e Ktor; testes com JUnit 5, Kotest e MockK. Usar Spring Boot 4.1 + Kotlin 2.3: null safety do Spring via JSpecify (sem platform types), módulo `spring-boot-kotlinx-serialization-json`, `BeanRegistrarDsl` e propagação de contexto em coroutines (novo 2026-12-11).
4. Migração: converter um serviço Java, misturando as duas linguagens.

## Go (8–10 semanas)

1. *A Tour of Go*, *Effective Go*, *Learning Go* (Bodner, 2ª ed.): tipos, interfaces implícitas, erros como valores, generics. Versão de referência: Go 1.26 (`new(expr)`, Green Tea GC padrão, `go fix` com modernizers, `errors.AsType`) (novo 2026-12-12).
2. Concorrência: goroutines, channels, select, context, worker pool, fan-in/fan-out; *Concurrency in Go*.
3. Serviços: net/http + chi, gRPC, pgx ou sqlc, table-driven tests, pprof.
4. Plataforma: operador ou CLI para Kubernetes (client-go, Cobra).

## Depois

Python como terceira (ecossistema de IA da trilha 2). Rust só se mirar baixa latência.

## Recomendações

| Passo | Recurso |
| --- | --- |
| Vídeos | Canal oficial do Kotlin (JetBrains); Spring Developer (Kotlin + Spring); freeCodeCamp (Go); Anthony GG (Go) |
| Documentação | kotlinlang.org e Kotlin Koans; Spring Boot com Kotlin; A Tour of Go; Effective Go |
| Livros | Kotlin in Action 2ª ed.; Learning Go 2ª ed.; Concurrency in Go |

## Projetos

- Kotlin: serviço de faturamento ou conciliação (domínio que ele conhece) com Spring Boot, coroutines, Testcontainers; ou reescrever um serviço do `cdc-consistency-lab`.
- Go: consumidor Kafka de alto throughput com métricas e benchmark contra a versão JVM.

## Checkpoints

- [ ] CP-3B-01 Kotlin Koans concluídos
- [ ] CP-3B-02 Coroutines e Flow: exercício comparando com Virtual Threads
- [ ] CP-3B-03 Serviço Spring Boot em Kotlin com testes (Kotest/MockK + Testcontainers) publicado
- [ ] CP-3B-04 Projeto misto Java + Kotlin (migração parcial)
- [ ] CP-3B-05 Currículo: Kotlin passa de "(estudo)" para projeto citável
- [ ] CP-3B-06 Tour of Go + Effective Go
- [ ] CP-3B-07 Exercícios de concorrência em Go (worker pool, fan-in/fan-out, context)
- [ ] CP-3B-08 Consumidor Kafka em Go com testes e benchmark contra JVM
- [ ] CP-3B-09 CLI ou operador Kubernetes em Go
