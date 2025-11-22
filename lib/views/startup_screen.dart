import 'package:flutter/material.dart';

import '../services/storage_service.dart';
import 'onboarding_screen.dart';
import 'home_screen.dart';

class StartupScreen extends StatelessWidget {
  const StartupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: StorageService().isOnboardingCompleted(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        final done = snapshot.data ?? false;
        return done ? const HomeScreen() : const OnboardingScreen();
      },
    );
  }
}