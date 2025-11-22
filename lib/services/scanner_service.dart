import 'dart:math';

import '../utils/mock_data.dart';

class ScannerService {
  static final Map<String, String> _barcodeMap = Map<String, String>.from(MockScanData.barcodeToItem);
  static final Map<String, String> _dynamicMap = <String, String>{};

  String normalize(String s) => s.trim().toLowerCase();

  String? mapBarcode(String code) {
    final v = _barcodeMap[code];
    return v;
  }

  List<String> mockDetectedItems({int count = 8}) {
    final rng = Random(42);
    final values = _barcodeMap.values.toList();
    final Set<String> out = { ...MockScanData.commonFridgeItems };
    while (out.length < count && values.isNotEmpty) {
      final pick = values[rng.nextInt(values.length)];
      out.add(normalize(pick));
    }
    return out.toList();
  }

  List<String> mockImageFoods({int count = 6}) {
    final rng = Random(99);
    final pool = <String>{
      ...MockScanData.commonFridgeItems,
      ...MockScanData.barcodeToItem.values,
    }.toList();
    final Set<String> names = {};
    while (names.length < count && pool.isNotEmpty) {
      names.add(normalize(pool[rng.nextInt(pool.length)]));
    }
    return names.toList();
  }

  String resolveBarcode(String code) {
    final n = _barcodeMap[code];
    if (n != null) return normalize(n);
    final existing = _dynamicMap[code];
    if (existing != null) return normalize(existing);
    final pool = <String>{
      ...MockScanData.commonFridgeItems,
      ...MockScanData.barcodeToItem.values,
    }.toList();
    final pick = pool[Random(code.hashCode).nextInt(pool.length)];
    _dynamicMap[code] = pick;
    return normalize(pick);
  }
}