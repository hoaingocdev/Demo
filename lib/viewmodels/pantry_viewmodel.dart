import 'package:flutter/foundation.dart';

import '../services/storage_service.dart';
import '../utils/constants.dart';

class PantryViewModel extends ChangeNotifier {
  final StorageService _storageService;

  PantryViewModel({StorageService? storageService})
      : _storageService = storageService ?? StorageService();

  List<String> _items = <String>[];
  bool _loading = false;

  List<String> get items => List.unmodifiable(_items);
  bool get loading => _loading;

  Future<void> load() async {
    _loading = true;
    notifyListeners();
    _items = await _storageService.loadPantry();
    _items = _items.where((e) => e.trim().isNotEmpty).toList();
    await _storageService.savePantry(_items);
    _loading = false;
    notifyListeners();
  }

  Future<void> addItem(String item) async {
    final trimmed = item.trim();
    if (trimmed.isEmpty) return;
    _items.add(trimmed);
    await _storageService.savePantry(_items);
    notifyListeners();
  }

  Future<void> removeItem(String item) async {
    _items.remove(item);
    await _storageService.savePantry(_items);
    notifyListeners();
  }

  Future<void> scanFridge() async {
    _items = List<String>.from(SampleData.fridgeScanItems);
    await _storageService.savePantry(_items);
    notifyListeners();
  }

  Future<void> addItems(List<String> items) async {
    final normalized = items.map((e) => e.trim()).where((e) => e.isNotEmpty);
    final set = Set<String>.from(_items);
    set.addAll(normalized);
    _items = set.toList();
    await _storageService.savePantry(_items);
    notifyListeners();
  }

  Future<void> clearAll() async {
    _items = <String>[];
    await _storageService.savePantry(_items);
    notifyListeners();
  }
}
