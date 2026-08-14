# Estado atual do projeto

> **Este é o único arquivo que deve mudar com frequência.** `PROMPT.md` fica
> estável; os arquivos de `docs/phases/` só ganham detalhe quando a fase
> chega. Atualize esta página ao final de toda sessão relevante — é ela que
> permite começar a próxima conversa sem reexplicar nada.

## Fase atual

**Fase 1 — Fundação: ✅ concluída em 2026-08-13.** Todo o Definition of Done
foi fechado — ver [`docs/phases/fase-01-fundacao.md`](../phases/fase-01-fundacao.md)
para o histórico completo (escopo, decisões, retrospectiva).

**Fase 2 — Modelo e persistência: 🟡 em andamento** desde 2026-08-13. Ver
[`docs/phases/fase-02-modelo-e-persistencia.md`](../phases/fase-02-modelo-e-persistencia.md)
para escopo, DoD (parcialmente fechado) e decisões, e o roteiro completo em
[`docs/phases/README.md`](../phases/README.md).

## O que existe de fato no código (verificado em 2026-08-13)

- Repositório git inicializado, 8 commits (Fase 1 completa + persistência
  Hive da Fase 2 em andamento).
- `pubspec.yaml`: `flutter_riverpod 3.3.2`, `go_router 17.5.0`,
  `hive`/`hive_flutter`, além do padrão do template.
- Estrutura de pastas feature-first:
  - `lib/core/theme/app_theme.dart` — tema Material 3 claro/escuro.
  - `lib/core/router/app_router.dart` — GoRouter, uma única rota (`/`).
  - `lib/core/native/native_automation_service.dart` — abstração do
    `MethodChannel` nativo.
  - `lib/features/automations/domain/models/automation.dart` — modelo
    `Automation`/`AutomationTrigger`/`AutomationAction` (JSON declarativo,
    `toJson`/`fromJson` manuais).
  - `lib/features/automations/data/repositories/automations_repository.dart`
    — interface `AutomationsRepository` + implementação
    `HiveAutomationsRepository` (persistência local real).
  - `lib/features/automations/presentation/screens/automations_list_screen.dart`
    — tela inicial; `AutomationsNotifier` lê/escreve no repositório Hive
    (não é mais só estado em memória). Botão "+" cria uma automação de
    teste; ainda não há UI pra editar ou apagar.
- `lib/main.dart`: `Hive.initFlutter()` + `Hive.openBox<Map>('automations')`
  antes do `runApp`, dentro de `ProviderScope` + `MaterialApp.router`.
- Android: `MainActivity.kt` trata o método `"ping"` via `MethodChannel`
  (canal `com.github.moisesmarq.movaflow/automations`) — esqueleto da
  bridge, sem motor de execução real. `EventChannel` ainda não existe
  (proposital — fica para a Fase 5).
- `test/widget_test.dart`: 2 testes (estado vazio, adicionar automação),
  usando `FakeAutomationsRepository` em memória via
  `ProviderScope(overrides: ...)` — não depende do Hive real.
- Validado nesta sessão: `flutter analyze`/`flutter test` passam, e teste
  manual real no emulador — criar automação, matar o processo
  (`am force-stop`), reabrir, e confirmar que os dados persistem.
- `docs/adr/0001-automacoes-como-json-declarativo.md`: primeiro ADR,
  **aceito** — formaliza a decisão de automações como JSON declarativo,
  nunca código executável.
- `minSdk` ainda **não** foi fixado em 26 — continua no default do Flutter
  (decisão em aberto, ver abaixo). Módulo iOS presente (padrão do
  template), fora do escopo do projeto.

## Decisões em aberto (precisam de confirmação do estudante)

- **`minSdk`**: ainda não decidido/aplicado. Proposta original era 26 (para
  adaptive icons sem fallback e por ser um piso confortável para
  WorkManager/BLE em fases futuras) — precisa ser confirmado e de fato
  escrito em `android/app/build.gradle.kts` quando formos mexer nisso.
- **`freezed`/`json_serializable`**: ainda não decidido se entram na Fase 2
  (quando o modelo de dados tende a crescer) ou se os modelos Dart
  continuam com `toJson`/`fromJson` escritos à mão.
- **Schema compartilhado Dart/Kotlin**: ainda não decidido se os modelos de
  automação em Dart e Kotlin serão mantidos manualmente em sincronia ou se
  vale definir um schema único (ex.: JSON Schema) quando o modelo Kotlin
  for criado (Fase 2/3).

## Próximo passo sugerido

Itens ainda abertos no DoD da Fase 2 (ver
`docs/phases/fase-02-modelo-e-persistencia.md`):

1. Expor `delete` na UI (o método já existe no repositório).
2. Alguma forma de editar campos básicos de uma automação existente.
3. Decidir: `freezed`/`json_serializable` entram agora ou os modelos
   continuam manuais?
4. Decidir: schema compartilhado Dart/Kotlin agora, ou mantido manual?
5. Fechando esses pontos, atualizar o DoD, escrever a retrospectiva da
   Fase 2 e fechar a fase (mesmo padrão usado pra fechar a Fase 1).
