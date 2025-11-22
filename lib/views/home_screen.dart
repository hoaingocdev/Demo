import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodels/pantry_viewmodel.dart';
import '../viewmodels/pairings_viewmodel.dart';
import '../viewmodels/language_viewmodel.dart';
import '../widgets/suggestion_card.dart';
import 'pairing_detail_screen.dart';
import 'scan_food_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PantryViewModel>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final pantryVM = context.watch<PantryViewModel>();
    final pairingsVM = context.watch<PairingsViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: Text(context.watch<LanguageViewModel>().tr('What Should I Eat With What?')),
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
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      decoration: InputDecoration(
                        labelText: context.watch<LanguageViewModel>().tr('Add pantry item'),
                        border: const OutlineInputBorder(),
                      ),
                      onSubmitted: (v) {
                        pantryVM.addItem(v);
                        _controller.clear();
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  FilledButton(
                    onPressed: () {
                      pantryVM.addItem(_controller.text);
                      _controller.clear();
                    },
                    child: Text(context.watch<LanguageViewModel>().tr('Add')),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  FilledButton.icon(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const ScanFoodScreen()),
                      );
                    },
                    icon: const Icon(Icons.document_scanner_outlined),
                    label: Text(context.watch<LanguageViewModel>().tr('Scan Food')),
                  ),
                  const SizedBox(width: 12),
                  FilledButton.icon(
                    onPressed: pantryVM.items.isEmpty
                        ? null
                        : () async {
                            await context.read<PairingsViewModel>().suggestPairings(pantryVM.items);
                          },
                    icon: const Icon(Icons.restaurant_menu),
                    label: Text(context.watch<LanguageViewModel>().tr('Suggest Pairings')),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Text(
                    context.watch<LanguageViewModel>().tr('Pantry'),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: pantryVM.items.isEmpty
                        ? null
                        : () {
                            context.read<PantryViewModel>().clearAll();
                            context.read<PairingsViewModel>().clear();
                          },
                    child: Text(
                      context.watch<LanguageViewModel>().tr('Delete All'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              if (pantryVM.loading)
                const Center(child: CircularProgressIndicator())
              else if (pantryVM.items.isEmpty)
                const _EmptyPantry()
              else
                _PantryList(items: pantryVM.items),
              const SizedBox(height: 24),
              Row(
                children: [
                  Text(
                    context.watch<LanguageViewModel>().tr('Suggestions'),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: pairingsVM.suggestions.isEmpty
                        ? null
                        : () {
                            context.read<PairingsViewModel>().clear();
                          },
                    child: Text(
                      context.watch<LanguageViewModel>().tr('Delete All'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              if (pairingsVM.loading)
                const Center(child: CircularProgressIndicator())
              else if (pairingsVM.suggestions.isEmpty)
                Text(context.watch<LanguageViewModel>().tr('No suggestions yet. Tap "Suggest Pairings".'))
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: pairingsVM.suggestions.length,
                  itemBuilder: (context, index) {
                    final pairing = pairingsVM.suggestions[index];
                    return SuggestionCard(
                      pairing: pairing,
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => PairingDetailScreen(pairing: pairing),
                          ),
                        );
                      },
                      onDelete: () {
                        context.read<PairingsViewModel>().removeSuggestionAt(index);
                      },
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PantryList extends StatelessWidget {
  final List<String> items;

  const _PantryList({required this.items});

  @override
  Widget build(BuildContext context) {
    final pantryVM = context.read<PantryViewModel>();
    return Card(
      child: ListView.separated(
        shrinkWrap: true,
        padding: EdgeInsets.zero,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: items.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = items[index];
          return ListTile(
            title: Text(item),
            trailing: IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: () {
                pantryVM.removeItem(item);
                context.read<PairingsViewModel>().removeSuggestionsContaining(item);
              },
            ),
          );
        },
      ),
    );
  }
}

class _EmptyPantry extends StatelessWidget {
  const _EmptyPantry();

  @override
  Widget build(BuildContext context) {
    final lang = context.watch<LanguageViewModel>();
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Theme.of(context).colorScheme.outline),
        color: Theme.of(context).colorScheme.surface,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            lang.tr('Your pantry is empty'),
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 8),
          Text(
            lang.tr('Use Scan buttons above or add items manually.'),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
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
