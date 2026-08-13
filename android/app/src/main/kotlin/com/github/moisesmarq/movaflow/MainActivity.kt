package com.github.moisesmarq.movaflow

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/**
 * Esqueleto da bridge Flutter<->Kotlin (Fase 1 — Fundação).
 *
 * Só responde ao método "ping", para provar que a comunicação via
 * MethodChannel funciona de ponta a ponta. O motor de execução real de
 * automações (triggers/actions nativos) entra na Fase 3; quando isso
 * acontecer, o ideal é esse dispatch sair daqui e virar uma classe própria
 * (ex.: AutomationEngine), para o MainActivity não virar um "deus" que
 * conhece toda a lógica do app.
 */
class MainActivity : FlutterActivity() {
    private val channelName = "com.github.moisesmarq.movaflow/automations"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channelName)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "ping" -> result.success("pong")
                    else -> result.notImplemented()
                }
            }
    }
}
