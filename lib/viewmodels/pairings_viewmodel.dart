import 'package:flutter/foundation.dart';

import '../models/pairing.dart';
import '../services/ai_service.dart';

class PairingsViewModel extends ChangeNotifier {
  final AIService _aiService;

  PairingsViewModel({AIService? aiService})
      : _aiService = aiService ?? AIService();

  List<Pairing> _suggestions = <Pairing>[];
  bool _loading = false;

  List<Pairing> get suggestions => List.unmodifiable(_suggestions);
  bool get loading => _loading;

  Future<void> suggestPairings(List<String> pantry) async {
    _loading = true;
    notifyListeners();
    final res = await _aiService.getPairings(pantry);
    final pantryLower = pantry.map((e) => e.trim().toLowerCase()).toSet();
    _suggestions = res.where((p) {
      if (p.components.isEmpty) return false;
      final primary = p.components.first.toLowerCase();
      return pantryLower.contains(primary);
    }).toList();
    _loading = false;
    notifyListeners();
  }

  void clear() {
    _suggestions = <Pairing>[];
    notifyListeners();
  }

  void removeSuggestionsContaining(String item) {
    final key = item.trim().toLowerCase();
    _suggestions = _suggestions
        .where((p) => !p.components.map((e) => e.toLowerCase()).contains(key))
        .toList();
    notifyListeners();
  }

  void removeSuggestionAt(int index) {
    if (index < 0 || index >= _suggestions.length) return;
    _suggestions.removeAt(index);
    notifyListeners();
  }
}