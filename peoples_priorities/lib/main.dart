// lib/main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'core/providers/app_state.dart';
import 'core/services/i18n_service.dart';
import 'features/citizen/citizen_portal.dart';
import 'features/dashboard/mp_dashboard.dart';
import 'features/gcp/gcp_console.dart';
import 'features/shell/app_shell.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => AppState(),
      child: const PeoplesPrioritiesApp(),
    ),
  );
}

class PeoplesPrioritiesApp extends StatelessWidget {
  const PeoplesPrioritiesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'People\'s Priorities',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const AppShell(),
    );
  }
}
