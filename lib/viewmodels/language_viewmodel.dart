import 'package:flutter/foundation.dart';

import '../services/translation_service.dart';

class LanguageViewModel extends ChangeNotifier {
  final TranslationService _service = TranslationService();
  String _code = 'en';

  String get code => _code;

  void setLanguage(String code) {
    _code = code.toLowerCase();
    notifyListeners();
  }

  String tr(String text) {
    return _service.translateSync(text, _code);
  }
}