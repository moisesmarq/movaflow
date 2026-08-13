# Fase 3 — Motor de execução

> Esqueleto de fase futura. Escopo e Definition of Done completos serão
> escritos junto com o estudante quando esta fase começar (ver ciclo
> Analisar → Planejar → Implementar → Revisar em `docs/ai/PROMPT.md`).

## Objetivo (provisório)

Fazer uma automação salva (Fase 2) de fato rodar: implementar em Kotlin um
primeiro gatilho (ex.: horário do dia, ou conectar em uma rede Wi-Fi) e uma
primeira ação (ex.: enviar notificação, ou abrir um app), orquestrados via
`WorkManager` e/ou `Service`, interpretando o JSON declarativo da
automação — nunca executando código arbitrário.

## Perguntas a resolver quando a fase começar

- Qual o primeiro par (gatilho, ação) mais simples de implementar
  ponta-a-ponta, para validar a arquitetura antes de escalar para mais
  tipos?
- Como o Kotlin representa "fonte de verdade" da automação registrada e
  como notifica o Flutter quando ela dispara (via `EventChannel` — detalhar
  na Fase 5, ou já parcialmente aqui)?
- Estratégia de energia/bateria: como evitar que o motor de execução seja
  agressivo demais e o Android mate o processo em background.
