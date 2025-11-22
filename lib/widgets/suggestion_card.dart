import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/pairing.dart';
import '../services/nutrition_service.dart';
import '../viewmodels/language_viewmodel.dart';
import 'component_chips.dart';

class SuggestionCard extends StatelessWidget {
  final Pairing pairing;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;

  const SuggestionCard({super.key, required this.pairing, this.onTap, this.onDelete});

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<LanguageViewModel>();
    final kcal = NutritionService().estimateCalories(pairing.components).round();
    final translatedTitle = lang.tr(pairing.title);
    final translatedExplanation = lang.tr(pairing.explanation);
    final translatedComponents = pairing.components.map(lang.tr).toList();
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(translatedTitle, style: Theme.of(context).textTheme.titleMedium),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: onDelete,
                    tooltip: 'Delete',
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ComponentChips(components: translatedComponents),
              Text(
                '≈ $kcal kcal',
                style: Theme.of(context)
                    .textTheme
                    .labelMedium
                    ?.copyWith(color: Theme.of(context).colorScheme.secondary),
              ),
              const SizedBox(height: 8),
              Text(translatedExplanation, style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
        ),
      ),
    );
  }
}