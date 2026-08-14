# Roteiro de fases — MovaFlow

> Índice de navegação. Cada fase só ganha detalhe completo (escopo, DoD,
> decisões, retrospectiva) quando chega a sua vez — ver `PROMPT.md` seção 3.
> Este roteiro é uma **proposta inicial** (2026-08-13), pensada para dar
> visão de longo prazo; a ordem e o conteúdo de cada fase podem mudar
> conforme o projeto avança — mudança de escopo aqui deve ser uma decisão
> consciente, não um deslize.

| Fase | Objetivo (1 linha) | Status |
|---|---|---|
| [01 — Fundação](./fase-01-fundacao.md) | Projeto rodando (Flutter + Android), arquitetura base e primeira tela, sem lógica de automação ainda. | ✅ concluída (2026-08-13) |
| [02 — Modelo e persistência](./fase-02-modelo-e-persistencia.md) | Modelo de automação (JSON declarativo) em Dart e Kotlin, com CRUD local simples (sem editor visual). | 🟡 em andamento |
| [03 — Motor de execução](./fase-03-motor-de-execucao.md) | Primeiros gatilhos e ações reais rodando em Kotlin (ex.: 1-2 triggers, 1-2 actions), disparados a partir de uma automação salva. | ⚪ não iniciada |
| [04 — Editor visual](./fase-04-editor-visual.md) | UI para montar automações visualmente (escolher gatilho, adicionar/configurar ações), sem editar JSON à mão. | ⚪ não iniciada |
| [05 — Bridge e robustez](./fase-05-bridge-e-robustez.md) | `EventChannel` para status/logs em tempo real, tratamento de erros, permissões em runtime, execução em background confiável. | ⚪ não iniciada |
| [06 — Testes e qualidade](./fase-06-testes-e-qualidade.md) | Cobertura mínima de testes (Flutter e Kotlin) e revisão de casos de borda das automações já existentes. | ⚪ não iniciada |
| [07 — Polimento e release](./fase-07-polimento-e-release.md) | Ícone, onboarding, revisão de UX e preparação para publicação (sem publicar necessariamente). | ⚪ não iniciada |

## Fora do roteiro por enquanto (backlog de longo prazo)

Citado no `PROMPT.md` como visão de longo prazo, **não** planejado em nenhuma
fase acima ainda: geração de automações por IA, biblioteca de templates,
marketplace. Só entram no roteiro quando viram decisão consciente — até lá,
a arquitetura só precisa *permitir* isso no futuro, não implementar.
