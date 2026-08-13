# Fase 1 — Fundação

> ✅ **Fase concluída em 2026-08-13** — todo o Definition of Done abaixo
> está fechado. Ver `docs/ai/STATE.md` para a fase atual do projeto.

## Objetivo

Ter o projeto MovaFlow rodando de ponta a ponta — Flutter abrindo no
emulador/dispositivo, módulo Android sincronizando no Android Studio,
arquitetura base (pastas, dependências, tema) no lugar — **sem** nenhuma
lógica de automação real ainda. É a fase de "esqueleto em pé", não de
funcionalidade.

## Escopo

- Inicializar o repositório git (`git init` + primeiro commit).
- Adicionar as dependências base ao `pubspec.yaml`: Riverpod (estado/DI) e
  GoRouter (navegação).
- Criar a estrutura de diretórios feature-first (`lib/features/...`,
  `lib/core/...` ou equivalente) — a definir junto na sessão de
  implementação.
- Tema inicial (claro/escuro, Material 3).
- Uma tela inicial simples (ex.: lista de automações, ainda vazia ou com
  dado mockado) navegável via GoRouter.
- Modelo inicial de `Automation` em Dart, com `toJson`/`fromJson` escritos à
  mão (sem `freezed`/`json_serializable` por enquanto — ver decisão em
  aberto no `STATE.md`).
- Esqueleto da bridge Flutter↔Kotlin (`MethodChannel` + `EventChannel`),
  só com um método de teste (ex.: ping/pong) — **sem** motor de execução
  real ainda.
- Projeto Android abrindo e sincronizando sem erro no Android Studio.
- Primeiro ADR revisado e aceito (ex.: "Automações como dados declarativos
  em JSON, nunca código executável" — a decisão de segurança já citada no
  `PROMPT.md`, formalizada como ADR 0001).

## Fora de escopo (fica para fases seguintes)

- Motor de execução real de gatilhos/ações (Fase 3).
- Persistência real de automações (Fase 2).
- Editor visual de automação (Fase 4).
- Qualquer trigger ou action nativa de fato funcional.

## Definition of Done

- [x] `git init` feito, com pelo menos um commit inicial.
- [x] `flutter pub get` roda sem erro, com Riverpod e GoRouter no
      `pubspec.yaml`.
- [x] App abre no emulador/dispositivo sem crash e mostra a tela inicial.
      Validado em `emulator-5554`: instalado, aberto, sem `FATAL EXCEPTION`
      no logcat, tela "Minhas automações" com o estado vazio visível
      (confirmado por screenshot).
- [x] Projeto Android sincroniza no Android Studio sem erro de Gradle.
      Confirmado pelo estudante em 2026-08-13.
- [x] Chamada de teste via `MethodChannel` funciona (Flutter chama Kotlin e
      recebe resposta). Confirmado visualmente: "Bridge nativa: pong" na
      tela.
- [x] ADR 0001 revisado e aceito (ou revisado com mudanças registradas).
      Aceito pelo estudante em 2026-08-13, sem mudanças —
      `docs/adr/0001-automacoes-como-json-declarativo.md`.
- [x] `docs/ai/STATE.md` atualizado refletindo o fechamento da fase.
- [x] Retrospectiva desta fase escrita na seção abaixo (rascunho — ver nota
      na própria seção).

## Decisões tomadas nesta fase

- **2026-08-13**: escopo e DoD desta fase revisados e confirmados com o
  estudante — seguir como proposto (git init já feito).
- **2026-08-13**: estrutura de pastas definida como `lib/core/` (tema,
  router, bridge nativa — transversal a todo o app) e
  `lib/features/automations/{domain,presentation}` (a primeira fatia
  vertical). Sem camada `data/` ainda — não há persistência real nesta
  fase, criar a pasta vazia seria estrutura por dogma.
- **2026-08-13**: canal do `MethodChannel` nomeado
  `com.github.moisesmarq.movaflow/automations` (namespace do app + área).
  `EventChannel` propositalmente **não** criado ainda — fica para a Fase 5,
  quando houver eventos reais (status/log de execução) para emitir.
- **2026-08-13**: Riverpod usado na forma "clássica" (`Provider`,
  `FutureProvider`), sem `riverpod_generator` — coerente com a decisão de
  evitar `build_runner` na Fase 1.

## Retrospectiva

> Rascunho escrito pela IA ao fechar a fase — vale complementar com a sua
> própria percepção antes de considerar definitivo.

O que funcionou bem: incrementos pequenos e validados de verdade (rodar
`flutter analyze`/`test`, compilar o APK, instalar e abrir num emulador
real) pegaram um bug de contraste de cor (texto branco sobre fundo claro,
ilegível) antes que virasse um problema esquecido. O que foi mais difícil
que o esperado: descobrir, logo no início da sessão, que toda a
documentação de uma sessão anterior (`PROMPT.md`/`STATE.md` descrevendo um
projeto bem mais avançado) nunca tinha sido de fato gravada em disco —
exigiu parar e reconstruir do zero antes de poder confiar no que estava
"documentado". Para a próxima fase: manter o hábito de validar
visualmente/rodar antes de marcar algo como pronto, e desconfiar de estado
relatado em docs sem checar contra o código real quando a dúvida for
razoável.

## Histórico da fase

_(sessões antigas relacionadas a esta fase são arquivadas aqui conforme
`docs/ai/STATE.md` cresce.)_
