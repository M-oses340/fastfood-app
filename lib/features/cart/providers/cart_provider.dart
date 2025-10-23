import 'package:flutter/material.dart';

class CartProvider extends ChangeNotifier {
  final List<Map<String, String>> _items = [];

  List<Map<String, String>> get items => _items;

  double get totalPrice {
    double total = 0.0;
    for (var item in _items) {
      // Use 5.0 as a dummy price if needed; you can add a "price" field in your items
      total += double.tryParse(item['rate'] ?? '0') ?? 0;
    }
    return total;
  }

  void addItem(Map<String, String> item) {
    // Optional: prevent duplicates
    if (!_items.any((element) => element['text'] == item['text'])) {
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
