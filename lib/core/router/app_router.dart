import 'package:go_router/go_router.dart';

import '../../features/automations/presentation/screens/automations_list_screen.dart';

/// Rotas do MovaFlow. Só existe uma rota nesta fase — a lista de
/// automações. Novas rotas (editor, detalhe de automação) entram nas
/// fases seguintes conforme as telas forem criadas.
final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const AutomationsListScreen(),
    ),
  ],
);
