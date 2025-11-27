import '../models/cart_item.dart';
import '../models/product.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/foundation.dart';
import 'dart:convert';

class CartService extends ChangeNotifier {
  static const String _cartKey = 'cart_items';
  List<CartItem> _items = [];

  List<CartItem> get items => _items;

  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  double get total => _items.fold(0.0, (sum, item) => sum + item.total);

  Future<void> loadCart() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cartJson = prefs.getString(_cartKey);
      if (cartJson != null) {
        final List<dynamic> decoded = json.decode(cartJson);
        _items = decoded
            .map(
              (item) => CartItem(
                id: item['id'],
                productId: item['productId'],
                product: Product.fromJson(item['product']),
                quantity: item['quantity'],
                addedAt: DateTime.parse(item['addedAt']),
              ),
            )
            .toList();
      }
    } catch (e) {
      _items = [];
    }
  }

  Future<void> saveCart() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cartJson = json.encode(
        _items
            .map(
              (item) => {
                'id': item.id,
                'productId': item.productId,
                'product': item.product.toJson(),
                'quantity': item.quantity,
                'addedAt': item.addedAt.toIso8601String(),
              },
            )
            .toList(),
      );
      await prefs.setString(_cartKey, cartJson);
      notifyListeners();
    } catch (e) {
      // Handle error
    }
  }

  Future<void> addToCart(Product product, int quantity) async {
    final existingIndex = _items.indexWhere(
      (item) => item.productId == product.id,
    );

    if (existingIndex >= 0) {
      _items[existingIndex] = _items[existingIndex].copyWith(
        quantity: _items[existingIndex].quantity + quantity,
      );
    } else {
      _items.add(
        CartItem(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          productId: product.id,
          product: product,
          quantity: quantity,
          addedAt: DateTime.now(),
        ),
      );
    }

    await saveCart();
    notifyListeners();
  }

  Future<void> removeFromCart(String cartItemId) async {
    _items.removeWhere((item) => item.id == cartItemId);
    await saveCart();
    notifyListeners();
  }

  Future<void> updateQuantity(String cartItemId, int quantity) async {
    final index = _items.indexWhere((item) => item.id == cartItemId);
    if (index >= 0) {
      if (quantity <= 0) {
        await removeFromCart(cartItemId);
      } else {
        _items[index] = _items[index].copyWith(quantity: quantity);
        await saveCart();
        notifyListeners();
      }
    }
  }

  Future<void> clearCart() async {
    _items.clear();
    await saveCart();
    notifyListeners();
  }
}
