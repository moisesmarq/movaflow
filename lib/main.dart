import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

void main() {
  // ProviderScope precisa envolver todo o app para que qualquer widget
  // abaixo consiga usar `ref.watch`/`ref.read` em providers do Riverpod.
  runApp(const ProviderScope(child: MovaFlowApp()));
}

class MovaFlowApp extends StatelessWidget {
  const MovaFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'MovaFlow',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      routerConfig: appRouter,
    );
  }
}
