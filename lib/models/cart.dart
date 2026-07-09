import 'package:flutter/material.dart';
import 'product.dart';

class CartManager extends ChangeNotifier {
  static final CartManager instance = CartManager._internal();

  factory CartManager() {
    return instance;
  }

  CartManager._internal() {
    try {
      final chair = Product.all.firstWhere((p) => p.name == 'Orange Chair');
      final backpack = Product.all.firstWhere((p) => p.name == 'Rains Backpack Pacific');
      final lamp = Product.all.firstWhere((p) => p.name == 'Camber Table Lamp');
      
      _items[backpack] = 1;
      _items[lamp] = 1;
      _items[chair] = 1;
    } catch (_) {
      
    }
  }

  final Map<Product, int> _items = {};

  Map<Product, int> get items => Map.unmodifiable(_items);

  void addItem(Product product) {
    Product? existingKey;
    for (var key in _items.keys) {
      if (key.name == product.name) {
        existingKey = key;
        break;
      }
    }
    
    if (existingKey != null) {
      _items[existingKey] = _items[existingKey]! + 1;
    } else {
      _items[product] = 1;
    }
    notifyListeners();
  }

  void removeOneItem(Product product) {
    Product? existingKey;
    for (var key in _items.keys) {
      if (key.name == product.name) {
        existingKey = key;
        break;
      }
    }

    if (existingKey != null) {
      if (_items[existingKey]! > 1) {
        _items[existingKey] = _items[existingKey]! - 1;
      } else {
        _items.remove(existingKey);
      }
      notifyListeners();
    }
  }

  void deleteProduct(Product product) {
    Product? existingKey;
    for (var key in _items.keys) {
      if (key.name == product.name) {
        existingKey = key;
        break;
      }
    }

    if (existingKey != null) {
      _items.remove(existingKey);
      notifyListeners();
    }
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }

  double get totalPrice {
    double total = 0.0;
    _items.forEach((product, quantity) {
      total += product.price * quantity;
    });
    return total;
  }

  int get totalCount {
    int count = 0;
    _items.forEach((_, quantity) {
      count += quantity;
    });
    return count;
  }
}

