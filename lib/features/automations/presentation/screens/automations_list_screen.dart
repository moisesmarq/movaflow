import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/models/automation.dart';

/// Provider temporário: sempre retorna lista vazia.
///
/// Ainda não há persistência (isso é escopo da Fase 2) nem sincronização
/// com o Kotlin (esqueleto da bridge é escopo da Fase 1, mas sem dado real
/// fluindo ainda). Existe aqui só para a tela já nascer lendo de um
/// provider, em vez de dado hardcoded direto no widget — facilita trocar
/// por uma fonte real depois sem reescrever a tela.
final automationsProvider = Provider<List<Automation>>((ref) => const []);

class AutomationsListScreen extends ConsumerWidget {
  const AutomationsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final automations = ref.watch(automationsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Minhas automações')),
      body: automations.isEmpty
          ? const _EmptyState()
          : ListView.builder(
              itemCount: automations.length,
              itemBuilder: (context, index) {
                final automation = automations[index];
                return ListTile(
                  title: Text(automation.name),
                  subtitle: Text(automation.trigger.type),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Editor visual é escopo da Fase 4 — por enquanto só um placeholder.
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Editor de automações ainda não existe (Fase 4).'),
            ),
          );
        },
        tooltip: 'Nova automação',
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.bolt_outlined,
              size: 48,
              color: Theme.of(context).colorScheme.outline,
            ),
            const SizedBox(height: 12),
            Text(
              'Nenhuma automação ainda',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 4),
            Text(
              'Toque em "+" para criar a primeira.',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
