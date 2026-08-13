# Fase 1 — Fundação

> Ver `docs/ai/STATE.md` para o progresso mais atual desta fase.
> **Este escopo e DoD são uma proposta inicial (2026-08-13) — precisa ser
> revisado e confirmado com o estudante antes de virar compromisso.**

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

- [ ] `git init` feito, com pelo menos um commit inicial.
- [ ] `flutter pub get` roda sem erro, com Riverpod e GoRouter no
      `pubspec.yaml`.
- [ ] App abre no emulador/dispositivo sem crash e mostra a tela inicial.
- [ ] Projeto Android sincroniza no Android Studio sem erro de Gradle.
- [ ] Chamada de teste via `MethodChannel` funciona (Flutter chama Kotlin e
      recebe resposta).
- [ ] ADR 0001 revisado e aceito (ou revisado com mudanças registradas).
- [ ] `docs/ai/STATE.md` atualizado refletindo o fechamento da fase.
- [ ] Retrospectiva desta fase escrita na seção abaixo.

## Decisões tomadas nesta fase

- **2026-08-13**: escopo e DoD desta fase revisados e confirmados com o
  estudante — seguir como proposto (git init já feito).

_(demais decisões preenchidas conforme forem sendo tomadas — ex.: nome
final das pastas, biblioteca de tema, etc.)_

## Retrospectiva

_(escrever ao final da fase: o que funcionou, o que foi mais difícil que o
esperado, o que mudar na próxima fase — 3 a 5 linhas.)_

## Histórico da fase

_(sessões antigas relacionadas a esta fase são arquivadas aqui conforme
`docs/ai/STATE.md` cresce.)_
