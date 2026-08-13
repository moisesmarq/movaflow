# Estado atual do projeto

> **Este é o único arquivo que deve mudar com frequência.** `PROMPT.md` fica
> estável; os arquivos de `docs/phases/` só ganham detalhe quando a fase
> chega. Atualize esta página ao final de toda sessão relevante — é ela que
> permite começar a próxima conversa sem reexplicar nada.

## Fase atual

**Fase 1 — Fundação** — ver [`docs/phases/fase-01-fundacao.md`](../phases/fase-01-fundacao.md)
para escopo e DoD completos (proposta inicial de 2026-08-13, ainda a
confirmar com o estudante). Roteiro completo das próximas fases em
[`docs/phases/README.md`](../phases/README.md).

Status: 🔴 no ponto de partida real — o repositório contém apenas o scaffold
padrão gerado por `flutter create`, sem nenhuma customização de arquitetura,
dependência ou documentação aplicada ainda.

## O que existe de fato no código (verificado em 2026-08-13)

- Projeto Flutter criado via `flutter create` (nome do pacote: `movaflow`).
- `lib/main.dart`: o app contador padrão do template (`MyApp`/`MyHomePage`,
  "You have pushed the button this many times..."). Nenhuma tela própria do
  MovaFlow foi escrita ainda.
- `pubspec.yaml`: só as dependências padrão do template
  (`flutter`, `cupertino_icons`, `flutter_lints`). **Riverpod e GoRouter
  ainda não foram adicionados.**
- Módulo Android: `MainActivity.kt` é o padrão do template
  (`class MainActivity : FlutterActivity()`), sem nenhuma lógica própria.
  Namespace/applicationId já correto: `com.github.moisesmarq.movaflow`.
  `minSdk` ainda **não** foi fixado em 26 — está usando o default do
  Flutter (`flutter.minSdkVersion`).
- Módulo iOS: presente (padrão do template), fora do escopo do projeto por
  enquanto.
- `test/widget_test.dart`: ainda o teste padrão do contador (não testa nada
  do MovaFlow).
- **Não há repositório git** (`git init` nunca rodou).
- **Não existe `docs/`** além do que está sendo criado agora nesta sessão
  (`docs/ai/`). Não há `docs/phases/`, `docs/adr/`, `BACKLOG.md`,
  `ARCHITECTURE.md`, `CHANGELOG.md`.

## Nota sobre a sessão anterior

Uma versão anterior deste `STATE.md` (vista apenas dentro do contexto de uma
conversa passada, nunca gravada em disco) afirmava que várias dessas coisas
já tinham sido feitas — estrutura feature-first, bridge
`MethodChannel`/`EventChannel`, modelos de automação em Dart e Kotlin, dois
ADRs, tema Material 3, tela `AutomationsListScreen` via Riverpod. Nada disso
foi encontrado no repositório real ao verificar diretamente os arquivos
nesta sessão (2026-08-13). Está sendo tratado como trabalho que **não foi
persistido** — o planejamento e a metodologia (`PROMPT.md`) continuam
válidos, mas o progresso relatado foi zerado para bater com a realidade.

## Decisões em aberto (precisam de confirmação do estudante)

- **`minSdk`**: ainda não decidido/aplicado. Proposta original era 26 (para
  adaptive icons sem fallback e por ser um piso confortável para
  WorkManager/BLE em fases futuras) — precisa ser confirmado e de fato
  escrito em `android/app/build.gradle.kts` quando formos mexer nisso.
- **`freezed`/`json_serializable`**: ainda não decidido se entram já na Fase
  1 ou se os modelos Dart começam com `toJson`/`fromJson` escritos à mão
  para reduzir fricção de setup (evitando `build_runner` logo de cara).
- **Schema compartilhado Dart/Kotlin**: ainda não decidido se os modelos de
  automação em Dart e Kotlin serão mantidos manualmente em sincronia ou se
  vale definir um schema único (ex.: JSON Schema) desde já.

## Próximo passo sugerido

1. Rodar `git init` no projeto (ainda não é um repositório git).
2. Revisar com o estudante o escopo/DoD propostos em
   `docs/phases/fase-01-fundacao.md` (e o roteiro geral em
   `docs/phases/README.md`) — ajustar antes de tratar como compromisso, já
   que foram redigidos numa proposta inicial, não numa sessão de
   "Analisar/Planejar" conjunta de verdade.
3. A partir daí, planejar as tarefas pequenas (adicionar Riverpod/GoRouter,
   criar a estrutura feature-first, primeira tela, esqueleto da bridge
   Flutter↔Kotlin) e implementar incrementalmente, validando cada passo.
4. Criar o primeiro ADR real quando a primeira decisão de arquitetura for de
   fato implementada (ex.: ao introduzir a bridge nativa).
