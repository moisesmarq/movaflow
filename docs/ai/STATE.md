# Estado atual do projeto

> **Este é o único arquivo que deve mudar com frequência.** `PROMPT.md` fica
> estável; os arquivos de `docs/phases/` só ganham detalhe quando a fase
> chega. Atualize esta página ao final de toda sessão relevante — é ela que
> permite começar a próxima conversa sem reexplicar nada.

## Fase atual

**Fase 1 — Fundação: ✅ concluída em 2026-08-13.** Todo o Definition of Done
foi fechado — ver [`docs/phases/fase-01-fundacao.md`](../phases/fase-01-fundacao.md)
para o histórico completo (escopo, decisões, retrospectiva).

**Próxima: Fase 2 — Modelo e persistência**, ainda não iniciada. Ver
[`docs/phases/fase-02-modelo-e-persistencia.md`](../phases/fase-02-modelo-e-persistencia.md)
(esqueleto, sem escopo/DoD fechado ainda) e o roteiro completo em
[`docs/phases/README.md`](../phases/README.md).

## O que existe de fato no código (verificado em 2026-08-13)

- Repositório git inicializado, 4 commits (scaffold+docs iniciais, deps,
  estrutura+tela+router, bridge nativa).
- `pubspec.yaml`: dependências base adicionadas —
  `flutter_riverpod 3.3.2` e `go_router 17.5.0`, além do padrão do template.
- Estrutura de pastas feature-first:
  - `lib/core/theme/app_theme.dart` — tema Material 3 claro/escuro.
  - `lib/core/router/app_router.dart` — GoRouter, uma única rota (`/`).
  - `lib/core/native/native_automation_service.dart` — abstração do
    `MethodChannel` nativo.
  - `lib/features/automations/domain/models/automation.dart` — modelo
    `Automation`/`AutomationTrigger`/`AutomationAction` (JSON declarativo,
    `toJson`/`fromJson` manuais).
  - `lib/features/automations/presentation/screens/automations_list_screen.dart`
    — tela inicial, estado vazio, lê de providers Riverpod (ainda sem
    persistência real).
- `lib/main.dart` reescrito: `ProviderScope` + `MaterialApp.router`.
- Android: `MainActivity.kt` trata o método `"ping"` via `MethodChannel`
  (canal `com.github.moisesmarq.movaflow/automations`) — esqueleto da
  bridge, sem motor de execução real. `EventChannel` ainda não existe
  (proposital — fica para a Fase 5).
- `test/widget_test.dart` atualizado: testa a tela real do MovaFlow (estado
  vazio), não mais o contador padrão.
- Validado nesta sessão: `flutter analyze` e `flutter test` passam,
  `flutter build apk --debug` compila sem erro, app instalado e executado
  num emulador real sem crash, bridge nativa respondendo (`"pong"` visível
  na tela). **Sincronização no Android Studio confirmada pelo estudante.**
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

1. Fazer o "Analisar" real da Fase 2 junto com o estudante: onde persistir
   localmente (`SharedPreferences` vs. `Hive` vs. `sqflite`), se o schema
   compartilhado Dart/Kotlin entra agora, se `freezed`/`json_serializable`
   valem a pena neste ponto — ver as perguntas em aberto já listadas em
   `docs/phases/fase-02-modelo-e-persistencia.md`.
2. A partir das respostas, escrever o escopo/DoD completo da Fase 2 nesse
   mesmo arquivo (hoje é só um esqueleto).
3. Planejar as tarefas pequenas e implementar incrementalmente, com a mesma
   disciplina da Fase 1: validar cada incremento antes de seguir (analyze,
   test, rodar de verdade).
