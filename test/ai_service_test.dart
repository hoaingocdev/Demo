import 'package:flutter_test/flutter_test.dart';
import 'package:what_should_i_eat_with_what/services/ai_service.dart';

void main() {
  group('AIService minimum suggestions per ingredient', () {
    final service = AIService();

    Future<void> expectAtLeastThree(String ingredient) async {
      final res = await service.getPairings([ingredient]);
      final count = res
          .where((p) => p.components
              .map((e) => e.toLowerCase())
              .contains(ingredient.toLowerCase()))
          .length;
      expect(count >= 3, true,
          reason: 'Expected at least 3 suggestions for $ingredient, got $count');
    }

    test('chicken', () async {
      await expectAtLeastThree('chicken');
    });

    test('tomato', () async {
      await expectAtLeastThree('tomato');
    });

    test('rice', () async {
      await expectAtLeastThree('rice');
    });

    test('garlic', () async {
      await expectAtLeastThree('garlic');
    });
  });
}
