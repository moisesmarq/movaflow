// Teste mínimo da Fase 1: garante que o app sobe e mostra a tela inicial
// de automações com o estado vazio. Ainda não há lógica de negócio para
// testar de verdade — isso cresce a partir da Fase 2.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:movaflow/features/automations/data/repositories/automations_repository.dart';
import 'package:movaflow/features/automations/domain/models/automation.dart';
import 'package:movaflow/main.dart';

/// Repositório falso, só em memória — usado nos testes pra não depender do
/// Hive de verdade (que exige Hive.initFlutter()/openBox(), e os testes não
/// passam pelo main(), então essas chamadas nunca acontecem).
class FakeAutomationsRepository implements AutomationsRepository {
  final List<Automation> _items = [];

  @override
  List<Automation> getAll() => List.unmodifiable(_items);

  @override
  void save(Automation automation) => _items.add(automation);

  @override
  void delete(String id) => _items.removeWhere((a) => a.id == id);
}

void main() {
  testWidgets('AutomationsListScreen mostrar o estado vazio ao abrir', (
      WidgetTester tester,
      ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          automationsRepositoryProvider.overrideWithValue(
            FakeAutomationsRepository(),
          ),
        ],
        child: const MovaFlowApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Minhas automações'), findsOneWidget);
    expect(find.text('Nenhuma automação ainda'), findsOneWidget);
  });

  testWidgets('AutomationsListScreen adicionar uma automação', (
      WidgetTester tester,
      ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          automationsRepositoryProvider.overrideWithValue(
            FakeAutomationsRepository(),
          ),
        ],
        child: const MovaFlowApp(),
      ),
    );

    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.text('Nenhuma automação ainda'), findsNothing);
    expect(find.text('Automação de teste 1'), findsOneWidget);
  });
}