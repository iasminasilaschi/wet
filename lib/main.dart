import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app.dart';
import 'services/preferences_service.dart';
import 'state/hydration_controller.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        Provider<PreferencesService>(create: (_) => PreferencesService()),
        ChangeNotifierProxyProvider<PreferencesService, HydrationController>(
          create: (context) =>
              HydrationController(context.read<PreferencesService>()),
          update: (context, prefsService, previous) =>
              previous ?? HydrationController(prefsService),
        ),
      ],
      child: const WetApp(),
    ),
  );
}
