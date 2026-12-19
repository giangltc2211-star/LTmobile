import 'package:flutter/foundation.dart';

class ContainerDimensionController extends ChangeNotifier {
  double _radius = 50.0;
  String? _errorMessage;

  double get radius => _radius;
  String? get errorMessage => _errorMessage;

  void updateRadius(String input) {
    final trimmed = input.trim();

    if (trimmed.isEmpty) {
      _errorMessage = 'Vui lòng nhập bán kính từ 10 đến 200 pixel.';
      notifyListeners();
      return;
    }

    final double? parsed = double.tryParse(trimmed);
    if (parsed == null) {
      _errorMessage = 'Chỉ được phép nhập các chữ số từ 0 đến 9.';
      notifyListeners();
      return;
    }

    if (parsed < 10 || parsed > 200) {
      _errorMessage = 'Bán kính phải nằm trong khoảng từ 10 đến 200 pixel.';
      notifyListeners();
      return;
    }

    _radius = parsed;
    _errorMessage = null;
    notifyListeners();
  }

  void clearError() {
    if (_errorMessage != null) {
      _errorMessage = null;
      notifyListeners();
    }
  }
}
