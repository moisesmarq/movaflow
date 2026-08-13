# Fase 4 — Editor visual

> Esqueleto de fase futura. Escopo e Definition of Done completos serão
> escritos junto com o estudante quando esta fase começar (ver ciclo
> Analisar → Planejar → Implementar → Revisar em `docs/ai/PROMPT.md`).

## Objetivo (provisório)

Construir a UI em Flutter para montar uma automação visualmente — escolher
um gatilho dentre os suportados, adicionar uma ou mais ações e configurar
os parâmetros de cada uma — gerando o JSON declarativo automaticamente, sem
o usuário nunca precisar editá-lo à mão.

## Perguntas a resolver quando a fase começar

- Quantos tipos de gatilho/ação o editor precisa suportar no mínimo viável,
  dado o que a Fase 3 já implementou no motor?
- Como validar no editor que uma combinação de gatilho + ações é válida
  antes de salvar?
- Vale desenhar esta tela com algum padrão de builder/wizard, ou lista
  editável simples é suficiente para o escopo atual?
