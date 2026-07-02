import 'package:flutter/material.dart';
import '../models/laptop.dart';
import '../api_service.dart';

class ShopProvider with ChangeNotifier {
  List<Laptop> _laptops = [];
  List<Laptop> _cartItems = [];
  List<Laptop> _favoriteItems = [];
  bool _isLoading = false;

  List<Laptop> get laptops => _laptops;
  List<Laptop> get cartItems => _cartItems;
  List<Laptop> get favoriteItems => _favoriteItems;
  bool get isLoading => _isLoading;

  Future<void> fetchLaptops() async {
    _isLoading = true;
    notifyListeners();
    _laptops = await ApiService.getLaptops();
    _favoriteItems = await ApiService.loadFavorites();
    _isLoading = false;
    notifyListeners();
  }

  double get totalPrice => _cartItems.fold(0, (sum, item) => sum + (item.price * item.quantity));

  void toggleFavorite(Laptop laptop) {
    bool isExist = _favoriteItems.any((item) => item.name == laptop.name);
    if (isExist) {
      _favoriteItems.removeWhere((item) => item.name == laptop.name);
    } else {
      _favoriteItems.add(laptop);
    }
    ApiService.saveFavorites(_favoriteItems);
    notifyListeners();
  }

  void addToCart(Laptop laptop) {
    int index = _cartItems.indexWhere((item) => item.name == laptop.name);
    if (index >= 0) {
      _cartItems[index].quantity++;
    } else {
      _cartItems.add(laptop);
    }
    notifyListeners();
  }

  void updateQuantity(Laptop laptop, bool increment) {
    int index = _cartItems.indexWhere((item) => item.name == laptop.name);
    if (index >= 0) {
      if (increment) {
        _cartItems[index].quantity++;
      } else if (_cartItems[index].quantity > 1) {
        _cartItems[index].quantity--;
      }
      notifyListeners();
    }
  }

  void removeFromCart(Laptop laptop) {
    _cartItems.removeWhere((item) => item.name == laptop.name);
    notifyListeners();
  }
}