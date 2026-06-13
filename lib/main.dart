import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

void main() {
  runApp(
    const ProviderScope(
      child: PlantaoProApp(),
    ),
  );
}

class PlantaoProApp extends StatelessWidget {
  const PlantaoProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'PlantãoPro',
      theme: AppTheme.lightTheme,
      routerConfig: AppRouter.router,
    );
  }
}