// Teste mínimo da Fase 1: garante que o app sobe e mostra a tela inicial
// de automações com o estado vazio. Ainda não há lógica de negócio para
// testar de verdade — isso cresce a partir da Fase 2.

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:movaflow/main.dart';

void main() {
  testWidgets('AutomationsListScreen mostra o estado vazio ao abrir', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const ProviderScope(child: MovaFlowApp()),
    );
    await tester.pumpAndSettle();

    expect(find.text('Minhas automações'), findsOneWidget);
    expect(find.text('Nenhuma automação ainda'), findsOneWidget);
  });
}
