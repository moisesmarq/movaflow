/// Modelo de dados de uma automação — sempre um JSON declarativo,
/// **nunca** código executável embutido (ver `docs/ai/PROMPT.md`, seção 1).
///
/// Kotlin é a fonte de verdade de qual automação está de fato registrada e
/// em execução; este modelo em Dart é a cópia usada para exibir e editar na
/// UI, resincronizada com o Kotlin sempre que o app abre (ainda não
/// implementado — a bridge é só um esqueleto na Fase 1).
///
/// `toJson`/`fromJson` são escritos à mão por enquanto (sem `freezed`/
/// `json_serializable`), para não precisar de `build_runner` ainda nesta
/// fase — ver decisão em aberto em `docs/ai/STATE.md`.
class Automation {
  const Automation({
    required this.id,
    required this.name,
    required this.trigger,
    required this.actions,
    this.enabled = true,
  });

  final String id;
  final String name;
  final AutomationTrigger trigger;
  final List<AutomationAction> actions;
  final bool enabled;

  factory Automation.fromJson(Map<String, dynamic> json) {
    return Automation(
      id: json['id'] as String,
      name: json['name'] as String,
      trigger: AutomationTrigger.fromJson(
        json['trigger'] as Map<String, dynamic>,
      ),
      actions: (json['actions'] as List<dynamic>)
          .map((a) => AutomationAction.fromJson(a as Map<String, dynamic>))
          .toList(),
      enabled: json['enabled'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'trigger': trigger.toJson(),
      'actions': actions.map((a) => a.toJson()).toList(),
      'enabled': enabled,
    };
  }
}

/// Um gatilho é identificado por um `type` (ex.: `"time_of_day"`,
/// `"wifi_connected"` — os tipos concretos ainda não existem, entram na
/// Fase 3) e uma `config` livre com os parâmetros daquele tipo.
class AutomationTrigger {
  const AutomationTrigger({required this.type, this.config = const {}});

  final String type;
  final Map<String, dynamic> config;

  factory AutomationTrigger.fromJson(Map<String, dynamic> json) {
    return AutomationTrigger(
      type: json['type'] as String,
      config: (json['config'] as Map<String, dynamic>?) ?? const {},
    );
  }

  Map<String, dynamic> toJson() => {'type': type, 'config': config};
}

/// Mesma ideia do gatilho, mas para uma ação (ex.: `"send_notification"`,
/// `"open_app"`).
class AutomationAction {
  const AutomationAction({required this.type, this.config = const {}});

  final String type;
  final Map<String, dynamic> config;

  factory AutomationAction.fromJson(Map<String, dynamic> json) {
    return AutomationAction(
      type: json['type'] as String,
      config: (json['config'] as Map<String, dynamic>?) ?? const {},
    );
  }

  Map<String, dynamic> toJson() => {'type': type, 'config': config};
}
