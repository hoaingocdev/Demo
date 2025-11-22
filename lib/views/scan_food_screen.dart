import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../services/scanner_service.dart';
import '../viewmodels/pantry_viewmodel.dart';
import '../viewmodels/language_viewmodel.dart';

class ScanFoodScreen extends StatefulWidget {
  const ScanFoodScreen({super.key});

  @override
  State<ScanFoodScreen> createState() => _ScanFoodScreenState();
}

class _ScanFoodScreenState extends State<ScanFoodScreen> {
  final ScannerService _scanner = ScannerService();

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 1), () async {
      if (!mounted) return;
      final foods = _scanner.mockImageFoods();
      await context.read<PantryViewModel>().addItems(foods);
      if (mounted) Navigator.of(context).pop();
    });
  }

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<LanguageViewModel>();
    return Scaffold(
      appBar: AppBar(
        title: Text(lang.tr('Scan Food')),
      ),
      body: Center(
        child: Container(
          width: double.infinity,
          margin: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Theme.of(context).colorScheme.outline,
              width: 2,
            ),
            color: Theme.of(context).colorScheme.surface,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.videocam_outlined, size: 48),
              const SizedBox(height: 12),
              Text(
                lang.tr('Camera Preview Placeholder'),
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 12),
              const CircularProgressIndicator(),
            ],
          ),
        ),
      ),
    );
  }
}
