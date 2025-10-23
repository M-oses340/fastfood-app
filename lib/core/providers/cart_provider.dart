import 'package:flutter/foundation.dart';

class CartProvider extends ChangeNotifier {
  final List<Map<String, String>> _items = [];

  List<Map<String, String>> get items => _items;

  void addItem(Map<String, String> item) {
    // Avoid duplicates
    if (!_items.any((i) => i['text'] == item['text'])) {
      _items.add(item);
      notifyListeners();
    }
  }

  void removeItem(String name) {
    _items.removeWhere((item) => item['text'] == name);
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
