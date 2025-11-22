import 'package:image_picker/image_picker.dart';

import 'scanner_service.dart';

class ImageScanService {
  final ImagePicker _picker = ImagePicker();
  final ScannerService _scanner = ScannerService();

  Future<List<String>> pickFromCamera() async {
    final XFile? file = await _picker.pickImage(source: ImageSource.camera);
    if (file == null) return <String>[];
    return _scanner.mockImageFoods();
  }

  Future<List<String>> pickFromGallery() async {
    final XFile? file = await _picker.pickImage(source: ImageSource.gallery);
    if (file == null) return <String>[];
    return _scanner.mockImageFoods();
  }
}