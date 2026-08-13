// Teste mínimo da Fase 1: garante que o app sobe e mostra a tela inicial
// de automações com o estado vazio. Ainda não há lógica de negócio para
// testar de verdade — isso cresce a partir da Fase 2.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:movaflow/main.dart';

void main() {
  testWidgets('AutomationsListScreen mostrar o estado vazio ao abrir', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: MovaFlowApp()));
    await tester.pumpAndSettle();

    expect(find.text('Minhas automações'), findsOneWidget);
    expect(find.text('Nenhuma automação ainda'), findsOneWidget);
  });

  testWidgets('AutomationsListScreen adicionar uma automação', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: MovaFlowApp()));

    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.text('Nenhuma automação ainda'), findsNothing);
    expect(find.text('Automação de teste 1'), findsOneWidget);
  });
}
