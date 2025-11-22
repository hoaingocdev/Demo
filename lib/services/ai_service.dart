import 'dart:async';

import '../models/pairing.dart';

class AIService {
  Future<List<Pairing>> getPairings(List<String> pantry) async {
    await Future.delayed(const Duration(milliseconds: 600));
    final lower = pantry.map((e) => e.trim().toLowerCase()).toSet();
    final hasChicken = lower.contains('chicken');
    final hasGarlic = lower.contains('garlic');
    final hasTomato = lower.contains('tomato');
    final hasOliveOil = lower.contains('olive oil');
    final hasEgg = lower.contains('egg');
    final hasRice = lower.contains('rice');
    final hasCheese = lower.contains('cheese');
    final hasBread = lower.contains('bread');
    final hasSoy = lower.contains('soy sauce');

    final List<Pairing> results = [];

    if (hasChicken) {
      results.add(
        Pairing(
          title: 'Garlic Chicken with Tomato Salsa',
          components: [
            'chicken',
            'garlic',
            'tomato',
            'olive oil',
          ],
          explanation:
              'Savory garlic complements chicken while tomato adds brightness.',
        ),
      );
    }

    if (hasEgg && hasRice) {
      results.add(
        Pairing(
          title: 'Egg Fried Rice',
          components: ['egg', 'rice', 'garlic', 'soy sauce'],
          explanation:
              'Egg provides richness and protein; garlic and soy add umami.',
        ),
      );
    }

    if (hasTomato && hasCheese) {
      results.add(
        Pairing(
          title: 'Tomato Cheese Toast',
          components: ['tomato', 'cheese', 'bread', 'olive oil'],
          explanation: 'Tomato acidity balances the creamy, salty notes of cheese.',
        ),
      );
    }

    if (hasBread && hasGarlic && hasOliveOil) {
      results.add(
        Pairing(
          title: 'Garlic Bread',
          components: ['bread', 'garlic', 'olive oil'],
          explanation: 'Toasty bread with aromatic garlic and olive oil.',
        ),
      );
    }

    if (hasChicken && hasRice && hasGarlic) {
      results.add(
        Pairing(
          title: 'Chicken Garlic Rice Bowl',
          components: ['chicken', 'rice', 'garlic', if (hasSoy) 'soy sauce' else 'salt'],
          explanation: 'Hearty chicken over rice with savory garlic notes.',
        ),
      );
    }

    if (hasEgg && hasTomato && hasCheese) {
      results.add(
        Pairing(
          title: 'Tomato Cheese Omelette',
          components: ['egg', 'tomato', 'cheese', 'olive oil'],
          explanation: 'Creamy cheese and bright tomato folded into eggs.',
        ),
      );
    }

    if (hasTomato && hasRice && hasOliveOil) {
      results.add(
        Pairing(
          title: 'Tomato Rice Skillet',
          components: ['rice', 'tomato', 'garlic', 'olive oil'],
          explanation: 'Tomato and garlic infuse rice with tangy, savory depth.',
        ),
      );
    }

    // Ensure at least 3 suggestions for each entered item
    // staple ingredients list reserved for future use
    for (final item in lower) {
      int count = results.where((p) => p.components.map((e) => e.toLowerCase()).contains(item)).length;
      if (count >= 3) continue;

      String proper(String s) => s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);
      final display = proper(item);

      final List<Pairing> extras = [
        Pairing(
          title: '$display Garlic Sauté',
          components: [item, 'garlic', 'olive oil'],
          explanation: 'Garlic and olive oil add aroma and depth to $item.',
        ),
        Pairing(
          title: '$display with Tomato',
          components: [item, 'tomato', 'olive oil'],
          explanation: 'Bright tomato balances savory $item.',
        ),
        Pairing(
          title: '$display Rice Bowl',
          components: [item, 'rice', 'garlic', hasSoy ? 'soy sauce' : 'salt'],
          explanation: '$item served over rice with umami notes.',
        ),
        Pairing(
          title: '$display Cheese Toast',
          components: [item, 'cheese', 'bread', 'olive oil'],
          explanation: 'Creamy cheese and $item on crisp toast.',
        ),
      ];

      for (final ex in extras) {
        if (count >= 3) break;
        // Avoid duplicate titles
        final exists = results.any((p) => p.title == ex.title);
        if (!exists) {
          results.add(ex);
          count++;
        }
      }
    }

    return results;
  }
}

// TODO(Replace with TRAE API):
// 1) Inject your TRAE base URL and auth here.
// 2) Send POST to an endpoint like `/v1/pairings` with body:
//    { "pantry": ["chicken", "garlic", "tomato"] }
// 3) Expect JSON array of objects with fields: title, components[], explanation.
// 4) Parse into `Pairing` using `Pairing.fromJson`.
// 5) Consider prompt engineering; see README for a ready prompt.
