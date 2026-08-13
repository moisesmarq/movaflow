# Fase 2 — Modelo e persistência

> Esqueleto de fase futura. Escopo e Definition of Done completos serão
> escritos junto com o estudante quando esta fase começar (ver ciclo
> Analisar → Planejar → Implementar → Revisar em `docs/ai/PROMPT.md`).

## Objetivo (provisório)

Definir o modelo de dados de uma automação (estrutura JSON declarativa:
gatilho + lista de ações + metadados) em Dart e em Kotlin, e implementar
persistência local simples — salvar, listar, editar campos básicos e
apagar automações — sem editor visual ainda (pode ser via formulário
simples ou até edição de campos fixos).

## Perguntas a resolver quando a fase começar

- Onde persistir localmente: `SharedPreferences`, `Hive`, `SQLite` (via
  `sqflite`) ou outra opção? Trade-offs de cada uma para este caso de uso.
- Os dois modelos (Dart e Kotlin) continuam sincronizados manualmente, ou
  já vale introduzir um schema único (JSON Schema) nesta fase? (decisão em
  aberto desde a Fase 1 — ver `docs/ai/STATE.md`)
- `freezed`/`json_serializable` entram agora, já que o modelo vai crescer?
