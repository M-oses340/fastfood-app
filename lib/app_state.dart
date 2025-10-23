import 'package:flutter/foundation.dart';

class AppState extends ChangeNotifier {
  String? userName; // null if not logged in
  List<String> cartItems = [];

  // Set the logged-in user
  void setUserName(String name) {
    userName = name;
    notifyListeners();
  }

  // Add item to cart
  void addToCart(String item) {
    cartItems.add(item);
    notifyListeners();
  }

  // Remove item from cart
  void removeFromCart(String item) {
    cartItems.remove(item);
    notifyListeners();
  }
}
