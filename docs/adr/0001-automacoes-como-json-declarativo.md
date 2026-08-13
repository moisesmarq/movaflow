# ADR 0001: Automações como dados declarativos (JSON), nunca código executável

## Status

Aceito — 2026-08-13.

## Contexto

O MovaFlow é inspirado no app Atalhos (Shortcuts) da Apple: o usuário monta
uma automação combinando um gatilho com uma ou mais ações, de forma visual,
sem escrever código. Existem essencialmente duas formas de representar essa
automação internamente:

1. **Como dado declarativo** — um documento (JSON, no nosso caso) que
   descreve *o quê* deve acontecer (`{"trigger": {...}, "actions": [...]}`),
   interpretado por um motor fixo que sabe executar cada tipo conhecido de
   gatilho/ação.
2. **Como código** — a automação vira um trecho de script/código real,
   executado diretamente (ex.: gerar e rodar um snippet Kotlin/JS por
   automação).

A opção 2 é mais flexível (o usuário poderia expressar qualquer lógica), mas
abre uma superfície de execução de código arbitrário dentro do app — em um
app que roda em background, com acesso a notificações, apps instalados,
possivelmente localização e rede, isso é um risco de segurança sério e
difícil de conter (sandboxing de código arbitrário em Android não é trivial
nem gratuito).

## Decisão

Automações são **sempre** representadas como dados declarativos em JSON —
nunca como código executável embutido. Concretamente, o formato usado é:

```json
{
  "id": "...",
  "name": "...",
  "trigger": { "type": "...", "config": { } },
  "actions": [
    { "type": "...", "config": { } }
  ],
  "enabled": true
}
```

(já implementado em `lib/features/automations/domain/models/automation.dart`
no lado Dart; o modelo Kotlin equivalente entra na Fase 2/3, quando a
persistência e o motor de execução forem construídos).

Cada `trigger`/`action` tem um `type` (uma string de um conjunto fechado,
conhecido pelo motor em Kotlin) e uma `config` livre com os parâmetros
daquele tipo específico. O motor nativo (Kotlin, fonte de verdade da
automação registrada) só executa `type`s que ele reconhece explicitamente —
não há nenhum caminho para o JSON carregar comportamento que o motor não
tenha implementado de antemão.

## Consequências

- **Positivo — segurança**: uma automação salva não pode ter efeitos
  colaterais além dos que o motor já sabe fazer. Não existe injeção de
  código via automação, mesmo que o JSON venha de uma fonte não confiável
  (ex.: importar uma automação compartilhada por outra pessoa, cenário de
  "biblioteca de templates" citado como visão de longo prazo).
- **Positivo — previsibilidade**: dá para validar uma automação (tipos
  conhecidos, parâmetros no formato esperado) antes de executá-la, sem
  precisar "rodar" nada para saber o que ela faz.
- **Trade-off — extensibilidade limitada por design**: todo novo tipo de
  gatilho/ação exige uma mudança de código no motor Kotlin (e
  provavelmente no editor visual da Fase 4) — o usuário nunca pode
  "inventar" um tipo novo sozinho. Isso é aceito conscientemente: é o
  preço da opção 1 em vez da opção 2.
- **Implicação futura**: a visão de longo prazo de geração de automações
  por IA (citada no `PROMPT.md` como fora de escopo por enquanto) continua
  compatível com esta decisão — a IA geraria o JSON declarativo, não
  código; o motor continua sendo o único lugar que decide o que é possível
  executar.
