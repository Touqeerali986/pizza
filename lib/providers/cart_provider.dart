import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/pizza.dart';
import '../models/order.dart';
import '../constants/app_constants.dart';

class CartProvider with ChangeNotifier {
  List<CartItem> _items = [];
  bool _isLoading = false;
  String? _errorMessage;
  String? _appliedPromoCode;
  double _discount = 0.0;

  List<CartItem> get items => _items;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String? get appliedPromoCode => _appliedPromoCode;
  double get discount => _discount;

  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);
  double get subtotal => _items.fold(0.0, (sum, item) => sum + item.totalPrice);
  double get deliveryFee => _items.isEmpty ? 0.0 : AppConstants.defaultDeliveryFee;
  double get total => subtotal + deliveryFee - _discount;

  CartProvider() {
    _loadCartFromStorage();
  }

  Future<void> _loadCartFromStorage() async {
    try {
      _isLoading = true;
      notifyListeners();

      final prefs = await SharedPreferences.getInstance();
      final cartJson = prefs.getString(AppConstants.cartItems);

      if (cartJson != null) {
        final List<dynamic> cartData = json.decode(cartJson);
        _items = cartData.map((item) => CartItem.fromJson(item)).toList();
      }

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Failed to load cart data';
      notifyListeners();
    }
  }

  Future<void> _saveCartToStorage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cartJson = json.encode(_items.map((item) => item.toJson()).toList());
      await prefs.setString(AppConstants.cartItems, cartJson);
    } catch (e) {
      _errorMessage = 'Failed to save cart data';
      notifyListeners();
    }
  }

  void addToCart({
    required Pizza pizza,
    required PizzaSize size,
    List<String> selectedToppings = const [],
    int quantity = 1,
  }) {
    try {
      // Check if the same pizza with same size and toppings already exists
      final existingItemIndex = _items.indexWhere(
        (item) =>
            item.pizza.id == pizza.id &&
            item.size == size &&
            _listsEqual(item.selectedToppings, selectedToppings),
      );

      if (existingItemIndex != -1) {
        // Update quantity of existing item
        _items[existingItemIndex] = _items[existingItemIndex].copyWith(
          quantity: _items[existingItemIndex].quantity + quantity,
        );
      } else {
        // Add new item
        final cartItem = CartItem(
          pizza: pizza,
          size: size,
          selectedToppings: selectedToppings,
          quantity: quantity,
        );
        _items.add(cartItem);
      }

      _saveCartToStorage();
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Failed to add item to cart';
      notifyListeners();
    }
  }

  void updateQuantity(String itemId, int newQuantity) {
    try {
      final itemIndex = _items.indexWhere((item) => item.id == itemId);
      if (itemIndex != -1) {
        if (newQuantity <= 0) {
          _items.removeAt(itemIndex);
        } else {
          _items[itemIndex] = _items[itemIndex].copyWith(quantity: newQuantity);
        }
        _saveCartToStorage();
        notifyListeners();
      }
    } catch (e) {
      _errorMessage = 'Failed to update quantity';
      notifyListeners();
    }
  }

  void removeItem(String itemId) {
    try {
      _items.removeWhere((item) => item.id == itemId);
      _saveCartToStorage();
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Failed to remove item';
      notifyListeners();
    }
  }

  void clearCart() {
    try {
      _items.clear();
      _appliedPromoCode = null;
      _discount = 0.0;
      _saveCartToStorage();
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Failed to clear cart';
      notifyListeners();
    }
  }

  Future<bool> applyPromoCode(String promoCode) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      // Simulate API call to validate promo code
      await Future.delayed(const Duration(seconds: 1));

      // In a real app, you would validate the promo code with your backend
      // For demo purposes, we'll apply some mock promo codes
      if (promoCode.toUpperCase() == 'PIZZA10') {
        _appliedPromoCode = promoCode.toUpperCase();
        _discount = subtotal * 0.1; // 10% discount
        if (_discount > 5.0) _discount = 5.0; // Max $5 discount
      } else if (promoCode.toUpperCase() == 'SAVE5') {
        _appliedPromoCode = promoCode.toUpperCase();
        _discount = 5.0; // Fixed $5 discount
      } else if (subtotal >= 30.0 && promoCode.toUpperCase() == 'FREESHIP') {
        _appliedPromoCode = promoCode.toUpperCase();
        _discount = deliveryFee; // Free shipping
      } else {
        _isLoading = false;
        _errorMessage = 'Invalid promo code';
        notifyListeners();
        return false;
      }

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Failed to apply promo code';
      notifyListeners();
      return false;
    }
  }

  void removePromoCode() {
    _appliedPromoCode = null;
    _discount = 0.0;
    notifyListeners();
  }

  bool isItemInCart(String pizzaId, PizzaSize size, List<String> toppings) {
    return _items.any((item) =>
        item.pizza.id == pizzaId &&
        item.size == size &&
        _listsEqual(item.selectedToppings, toppings));
  }

  CartItem? getItemFromCart(String pizzaId, PizzaSize size, List<String> toppings) {
    try {
      return _items.firstWhere((item) =>
          item.pizza.id == pizzaId &&
          item.size == size &&
          _listsEqual(item.selectedToppings, toppings));
    } catch (e) {
      return null;
    }
  }

  int getItemQuantity(String pizzaId, PizzaSize size, List<String> toppings) {
    final item = getItemFromCart(pizzaId, size, toppings);
    return item?.quantity ?? 0;
  }

  // Helper method to compare two lists
  bool _listsEqual<T>(List<T> list1, List<T> list2) {
    if (list1.length != list2.length) return false;
    for (int i = 0; i < list1.length; i++) {
      if (list1[i] != list2[i]) return false;
    }
    return true;
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  // Get cart summary for checkout
  Map<String, dynamic> getCartSummary() {
    return {
      'items': _items,
      'itemCount': itemCount,
      'subtotal': subtotal,
      'deliveryFee': deliveryFee,
      'discount': _discount,
      'total': total,
      'promoCode': _appliedPromoCode,
    };
  }

  // Check if cart is empty
  bool get isEmpty => _items.isEmpty;

  // Check if cart has items
  bool get isNotEmpty => _items.isNotEmpty;

  // Get total items count
  int get totalItems => _items.fold(0, (sum, item) => sum + item.quantity);

  // Get cart items count for badge
  int get cartBadgeCount => totalItems > 99 ? 99 : totalItems;
}
