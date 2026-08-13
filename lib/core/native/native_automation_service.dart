import 'package:flutter/services.dart';

/// Ponte entre o Flutter e o motor nativo (Kotlin) que de fato executa as
/// automações. Kotlin é a fonte de verdade — o Flutter só consulta/ordena
/// através daqui.
///
/// Nesta fase (Fundação) isto é só um esqueleto: existe um único método,
/// [ping], usado para provar que a comunicação via `MethodChannel`
/// funciona de ponta a ponta. O `EventChannel` para eventos contínuos
/// (status/logs de execução em tempo real) entra na Fase 5 — não faz
/// sentido criá-lo agora sem nenhum evento real para emitir.
class NativeAutomationService {
  NativeAutomationService({MethodChannel? channel})
    : _channel = channel ?? const MethodChannel(_channelName);

  static const _channelName = 'com.github.moisesmarq.movaflow/automations';

  final MethodChannel _channel;

  /// Chama o método `ping` no lado Kotlin e retorna a resposta.
  /// Usado só para validar que a bridge está viva — sem significado de
  /// automação nenhum.
  Future<String> ping() async {
    final response = await _channel.invokeMethod<String>('ping');
    return response ?? '(sem resposta)';
  }
}
