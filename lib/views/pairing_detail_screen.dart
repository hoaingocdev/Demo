import 'package:flutter/material.dart';

import '../models/pairing.dart';
import '../widgets/component_chips.dart';
import '../services/nutrition_service.dart';
import '../viewmodels/language_viewmodel.dart';
import 'package:provider/provider.dart';
import '../widgets/step_list.dart';

class PairingDetailScreen extends StatelessWidget {
  final Pairing pairing;

  const PairingDetailScreen({super.key, required this.pairing});

  @override
  Widget build(BuildContext context) {
    final kcal = NutritionService().estimateCalories(pairing.components).round();
    final lang = context.watch<LanguageViewModel>();
    final translatedTitle = lang.tr(pairing.title);
    final translatedComponents = pairing.components.map(lang.tr).toList();
    return Scaffold(
      appBar: AppBar(
        title: Text(translatedTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.translate),
            onPressed: () {
              showModalBottomSheet<void>(
                context: context,
                builder: (ctx) => _LanguagePicker(
                  onSelect: (code) {
                    context.read<LanguageViewModel>().setLanguage(code);
                    Navigator.of(ctx).pop();
                  },
                ),
              );
            },
            tooltip: 'Translate',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(lang.tr('Components'),
                style: Theme.of(context).textTheme.titleMedium),
            ComponentChips(components: translatedComponents),
            const SizedBox(height: 16),
            Text(lang.tr('Estimated Calories'),
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text('≈ $kcal kcal'),
            const SizedBox(height: 16),
            Text(lang.tr('Explanation'),
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(lang.tr(pairing.explanation)),
            const SizedBox(height: 16),
            Text(lang.tr('Steps'), style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            StepList(steps: _generateQuickRecipeSteps(pairing).map(lang.tr).toList()),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  List<String> _generateQuickRecipeSteps(Pairing p) {
    final comps = p.components.map((e) => e.toLowerCase()).toList();
    final main = comps.isNotEmpty ? comps.first : 'protein';
    final hasOil = comps.contains('olive oil');
    final hasGarlic = comps.contains('garlic');
    final hasTomato = comps.contains('tomato');
    return [
      'Gather ingredients: ${p.components.join(', ')}',
      'Prep: mince garlic, chop tomato, and portion $main.',
      hasOil ? 'Heat olive oil in a pan over medium heat.' : 'Heat a non-stick pan over medium heat.',
      'Add $main and cook until lightly browned.',
      hasGarlic ? 'Add garlic and sauté until fragrant (30–60s).' : 'Add aromatics if available and sauté briefly.',
      hasTomato ? 'Add tomato and cook until softened.' : 'Add remaining ingredients and stir to combine.',
      'Season to taste and serve warm.',
    ];
  }
}

class _LanguagePicker extends StatelessWidget {
  final void Function(String code) onSelect;

  const _LanguagePicker({required this.onSelect});

  @override
  Widget build(BuildContext context) {
    final options = const <List<String>>[
      ['en', 'English'],
      ['vi', 'Tiếng Việt'],
      ['es', 'Español'],
      ['fr', 'Français'],
      ['de', 'Deutsch'],
      ['ja', '日本語'],
      ['pt', 'Português'],
      ['it', 'Italiano'],
      ['ko', '한국어'],
      ['zh', '中文'],
    ];
    return SafeArea(
      child: ListView.separated(
        padding: const EdgeInsets.all(8),
        itemCount: options.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final code = options[index][0];
          final name = options[index][1];
          return ListTile(
            title: Text(name),
            onTap: () => onSelect(code),
          );
        },
      ),
    );
  }
}
