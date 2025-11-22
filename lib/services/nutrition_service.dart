class NutritionService {
  static final Map<String, double> _portionKcal = {
    'chicken': 330,
    'garlic': 15,
    'tomato': 18,
    'olive oil': 119,
    'rice': 195,
    'egg': 70,
    'cheese': 121,
    'bread': 80,
    'soy sauce': 10,
    'salt': 0,
    'pepper': 2,
  };

  double estimateCalories(List<String> items) {
    double total = 0;
    for (final item in items) {
      final key = item.trim().toLowerCase();
      total += _portionKcal[key] ?? 50;
    }
    return total;
  }
}