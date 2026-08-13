# Fase 5 — Bridge e robustez

> Esqueleto de fase futura. Escopo e Definition of Done completos serão
> escritos junto com o estudante quando esta fase começar (ver ciclo
> Analisar → Planejar → Implementar → Revisar em `docs/ai/PROMPT.md`).

## Objetivo (provisório)

Deixar a comunicação Flutter↔Kotlin robusta para uso real: `EventChannel`
emitindo status/logs de execução das automações em tempo real para a UI,
tratamento de erros (o que acontece quando uma ação falha no meio da
automação), permissões pedidas em runtime (localização, notificações,
Wi-Fi, etc. conforme os gatilhos/ações já implementados) e execução em
background que sobrevive a otimizações agressivas de bateria do Android.

## Perguntas a resolver quando a fase começar

- Como representar e exibir o histórico/log de execuções de uma automação
  na UI?
- Estratégia de retry/erro: uma ação que falha aborta a automação inteira
  ou segue para a próxima?
- Como testar permissões em runtime de forma confiável (manual vs.
  instrumentado)?
