# Fase 2 — Modelo e persistência

> 🟡 Em andamento desde 2026-08-13. O modelo de dados (`Automation`) já
> existia desde a Fase 1 — o foco real desta fase é a persistência e o
> CRUD básico em cima dele.

## Objetivo

Fazer as automações sobreviverem ao fechamento do app: persistir
localmente o que até aqui só existia em memória (Fase 1), cobrindo o
ciclo básico de CRUD (criar, listar, editar, apagar) — ainda sem editor
visual de verdade (isso é Fase 4); "criar"/"editar" nesta fase continuam
sendo ações simplificadas/de teste, não um formulário de usuário real.

## Escopo

- Escolher e implementar a camada de persistência local.
- Abstrair a persistência atrás de uma interface (`AutomationsRepository`),
  para o resto do app não ficar acoplado à tecnologia de armazenamento
  escolhida.
- Criar uma automação e ela sobreviver a fechar/reabrir o app.
- Listar automações lendo do armazenamento real, não de estado só em
  memória.
- Apagar uma automação.
- Editar campos básicos de uma automação existente.
- Testes automatizados cobrindo o fluxo sem depender do armazenamento real
  (fake/mock).

## Fora de escopo (fica para fases seguintes)

- Editor visual de automação de verdade (Fase 4).
- Sincronizar com o modelo Kotlin / motor de execução (Fase 3+).
- Schema compartilhado Dart/Kotlin — segue em aberto, ver Decisões.

## Definition of Done

- [x] Camada de persistência local escolhida e implementada (**Hive**).
- [x] `AutomationsRepository` (interface) desacopla o resto do app da
      tecnologia de armazenamento escolhida.
- [x] Automação criada sobrevive a fechar e reabrir o app — validado
      manualmente no emulador (`am force-stop` + reabrir, dado ainda lá).
- [x] Testes automatizados usam um repositório fake, não dependem de Hive
      real — `flutter test` passando.
- [ ] Existe alguma forma de apagar uma automação pela UI (o método
      `delete` já existe no repositório, falta expor na tela).
- [ ] Existe alguma forma de editar campos básicos de uma automação
      existente.
- [ ] Decisão registrada: `freezed`/`json_serializable` entram nesta fase
      ou os modelos continuam com `toJson`/`fromJson` manuais?
- [ ] Decisão registrada: schema compartilhado Dart/Kotlin agora, ou
      mantido manual por enquanto?
- [ ] `docs/ai/STATE.md` atualizado refletindo o fechamento da fase.
- [ ] Retrospectiva escrita.

## Decisões tomadas nesta fase

- **2026-08-13**: escolhido **Hive** como mecanismo de persistência local,
  depois de comparar com `SharedPreferences` (reescreve a lista inteira a
  cada mudança — ruim conforme cresce) e `sqflite` (mais poder de consulta
  via SQL, mas exige desenhar schema/tabelas que não se justificam para o
  volume de dados de automações pessoais). Critérios decisivos: sem SQL,
  sem `build_runner`, cada automação como entrada independente na "gaveta"
  (`Box`).
- **2026-08-13**: interface `AutomationsRepository` e a implementação
  `HiveAutomationsRepository` ficam juntas em
  `lib/features/automations/data/repositories/automations_repository.dart`
  — escolha consciente de simplicidade. A alternativa considerada
  (interface em `domain/`, implementação em `data/`, mais "correto" por
  Clean Architecture pura) foi descartada por enquanto para não multiplicar
  arquivos sem necessidade concreta ainda.
- **2026-08-13**: bug real encontrado e corrigido — o Hive devolve
  `Map<dynamic, dynamic>` em **todos** os níveis aninhados ao ler do disco
  (inclusive dentro de `trigger`/`actions`), incompatível com o
  `Map<String, dynamic>` que `Automation.fromJson` exige. Corrigido fazendo
  o dado passar por `jsonEncode`/`jsonDecode` antes do `fromJson` — o
  round-trip de JSON sempre produz `Map<String, dynamic>` recursivamente.
  Só foi encontrado porque testamos o cenário real (matar o processo e
  reabrir); "adicionar e ver na tela" sozinho não bastava, porque usa o
  `state` em memória sem reler do disco.
- **2026-08-13**: testes usam `FakeAutomationsRepository` (implementação em
  memória) injetado via `ProviderScope(overrides: [...])`, em vez de
  inicializar o Hive de verdade nos testes — mantém os testes rápidos e
  independentes de I/O real.

## Retrospectiva

_(fase ainda em andamento — escrever quando fechar.)_

## Histórico da fase

_(sessões antigas relacionadas a esta fase são arquivadas aqui conforme
`docs/ai/STATE.md` cresce.)_
