# Trilha EN — Inglês

> Código: `EN` · Status: **ativa, prioridade nº 1** (definido pelo Yan em 2026-12-10: a trilha mais importante e mais difícil agora) · Prática: conversa por voz diária com o Claude como professor
> Situação: inglês intermediário há anos; já tentou vários cursos e não sai do platô. Vagas que exigem inglês forte: Airbnb, Visa, QuintoAndar, FullStack (FDE).

## Objetivo

Sair do platô intermediário para conversar com segurança em entrevistas técnicas e no dia a dia de um time internacional.

| Marco | Alvo | Quando (aprox.) |
| --- | --- | --- |
| Diagnóstico | Nível estimado (CEFR) e lista inicial de erros recorrentes | 1ª semana |
| M1 | 20 min de conversa sem travar em temas do dia a dia e de trabalho | fev/2027 |
| M2 | Pitch, projetos e comportamentais (STAR) fluentes; erros recorrentes caindo | mar/2027 |
| M3 | Entrevista técnica simulada de 45 min (system design) inteira em inglês | abr/2027 |

## Por que o platô acontece e o que esta trilha muda

O platô intermediário costuma vir de quatro coisas. Cada uma tem um antídoto na rotina:

| Causa | Antídoto |
| --- | --- |
| Pouco **output**: muita aula e leitura, pouca fala | Conversa por voz **todo dia** (20–30 min), mais do que qualquer curso anterior |
| Erros que se repetem sem ninguém marcar | **Registro de erros recorrentes** ([`ingles/erros.md`](../ingles/erros.md)): o professor cobra os mesmos pontos até sumirem |
| Vocabulário "de conforto" (sempre as mesmas palavras) | **Chunks e colocações** do mundo dele (tech, entrevistas), com repetição espaçada em [`ingles/vocabulario.md`](../ingles/vocabulario.md) |
| Ouvido treinado só com conteúdo fácil | **Input no nível certo**: talks técnicas e podcasts, com shadowing para pronúncia e ritmo |

## Rotina

| Quando | O quê | Tempo |
| --- | --- | --- |
| Todo dia (lembrete da aula) | Conversa por voz com o Claude no modo de voz, hands-free (ver abaixo) | 20–30 min |
| 4x por semana | Input: talk técnica ou podcast em inglês, com legenda em inglês; 5 min de shadowing de um trecho | 20 min |
| 2x por semana | Escrita: um texto curto (e-mail, resposta de entrevista, post) corrigido pelo Claude com explicação | 15 min |
| Domingo | Revisão: erros recorrentes da semana e 15 chunks do vocabulário | 15 min |

No método geral (vídeo → doc → artigo → prática), inglês segue a mesma lógica: **input** (vídeo/áudio) → **estudo pontual** (gramática ou vocabulário que apareceu como erro) → **output** (fala e escrita), e o output é diário.

## A aula diária por voz

- **Onde:** app do Claude no celular (funciona melhor), desktop ou web, no **modo de voz**, em hands-free (padrão: o Claude escuta e responde nas pausas). Em ambiente com barulho, usar push-to-talk.
- **Professor bilíngue:** a aula é em inglês, mas ele pode perguntar em português sempre que travar ou tiver dúvida. O professor responde em português, curto, mostra como dizer aquilo em inglês, pede que ele repita em inglês e volta para o inglês. O que ele precisou perguntar em português vira vocabulário das próximas aulas.
- **Configurar uma vez:** em Settings > Capabilities > Voice > Spoken language, escolher **English** (se não estiver lá, Settings > General > Voice > Language). Escolher a voz e a velocidade no ícone de engrenagem do modo de voz. Como ele vai misturar português, testar na 1ª aula se as perguntas em português são bem reconhecidas; se não forem, trocar o idioma falado para português e ver como fica o reconhecimento do inglês (o suporte a idiomas além do inglês está em beta, segundo a ajuda oficial).
- **Onde acontece:** no Project "English Teacher" do Claude, por voz. As instruções do Project são [`ingles/projeto-english-teacher.md`](../ingles/projeto-english-teacher.md), coladas uma vez só (versão sem acesso ao repositório de [`ingles/professor.md`](../ingles/professor.md); mudou o professor, atualizar as duas e colar de novo no Project).
- **Como começa:** a tarefa agendada "Inglês — aula de conversação" chega às 18:41 como notificação com o plano do dia (formato, tema, 3 erros em foco). Abrir o Project "English Teacher", começar uma conversa nova, tocar no ícone de onda sonora e dizer "Hi, I'm ready". O professor pergunta o plano do lembrete.
- **Como termina:** dizer "let's wrap up". O professor dá o feedback (3 acertos, 3 erros com a forma certa, 5 chunks novos) e registra a sessão, os erros e o vocabulário no repositório.

## Formatos de aula (o professor alterna)

1. **Free talk guiado:** assunto do dia, perguntas abertas, uma por vez.
2. **Role-play profissional:** daily, code review, incidente, negociação com produto.
3. **Entrevista:** "tell me about yourself", comportamentais em STAR, projetos (ZG 2.0, Analytics, toolkit de IA), system design falado.
4. **Explicar tecnologia:** ele explica um tema que está estudando nas outras trilhas (AWS, Kotlin, RAG) como se fosse para um colega.
5. **Situações do dia a dia:** viagem, restaurante, small talk.

## Recomendações

| Tipo | Recurso |
| --- | --- |
| Guia de uso do Claude | [Como usar o Claude para aprender inglês do zero](https://www.techtudo.com.br/guia/2026/07/como-usar-o-claude-para-aprender-ingles-do-zero-com-ajuda-da-ia-edsoftwares.ghtml) (TechTudo, 07/2026): definir nível e objetivo, Claude como professor que corrige e explica, role-play uma pergunta por vez, gramática por comparação e exercícios, plano personalizado. Limite apontado pelo próprio guia: pronúncia e escuta pedem áudio de verdade, por isso a trilha soma voz diária, talks e shadowing |
| Ajuda oficial | [Use voice mode](https://support.claude.com/en/articles/11101966-use-voice-mode) (Claude Help Center) |
| Input técnico | Talks do re:Invent, GOTO Conferences, InfoQ; podcasts Software Engineering Daily e The Changelog |
| Pronúncia | Shadowing de 2–3 min de um trecho de talk; YouGlish para ouvir uma palavra em contexto real |
| Entrevistas | Material já existente no `carreira`: `entrevistas/pratica-ingles.md` (pitch de 2 min, apresentação de 3–5 min, textos por projeto, pronúncia) |

## Checkpoints

- [ ] CP-EN-01 Configurar o modo de voz (idioma falado inglês, voz, velocidade) e fazer a 1ª aula
- [ ] CP-EN-02 Diagnóstico: nível estimado (CEFR) e 10 erros recorrentes iniciais em `ingles/erros.md`
- [ ] CP-EN-03 7 aulas por voz seguidas
- [ ] CP-EN-04 Pitch de 2 min ("tell me about yourself") fluente, sem ler
- [ ] CP-EN-05 30 aulas por voz no total
- [ ] CP-EN-06 Três projetos contados em inglês (30 s, 2 min, 5 min)
- [ ] CP-EN-07 Cinco respostas comportamentais em STAR treinadas por voz
- [ ] CP-EN-08 Primeiros 5 erros recorrentes marcados como resolvidos (sem aparecer por 2 semanas)
- [ ] CP-EN-09 Explicar por voz, por 10 min, um tema técnico estudado em outra trilha
- [ ] CP-EN-10 Entrevista técnica simulada de 45 min (system design) inteira em inglês
- [ ] CP-EN-11 60 aulas por voz no total
