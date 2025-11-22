import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'viewmodels/pantry_viewmodel.dart';
import 'viewmodels/pairings_viewmodel.dart';
import 'viewmodels/language_viewmodel.dart';
import 'views/startup_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PantryViewModel()),
        ChangeNotifierProvider(create: (_) => PairingsViewModel()),
        ChangeNotifierProvider(create: (_) => LanguageViewModel()),
      ],
      child: Builder(
        builder: (context) {
          final lang = context.watch<LanguageViewModel>();
          return MaterialApp(
            title: lang.tr('What Should I Eat With What?'),
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
              useMaterial3: true,
            ),
            home: const StartupScreen(),
          );
        },
      ),
    );
  }
}
