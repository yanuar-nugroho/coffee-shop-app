import 'package:appshop/models/cart_model.dart';
import 'package:appshop/models/product_models.dart';
import 'package:flutter/foundation.dart';

class CartProvider extends ChangeNotifier {
  Map<String, ProductCart> _products = {};
  int _totalPrice = 0;

  Map<String, ProductCart> get products {
    return {..._products};
  }

  int get totalPrice {
    for (var item in _products.values.toList()) {
      _totalPrice += item.totalPrice;
    }
    return _totalPrice;
  }

  increaseQty(String key) {
    _products.update(key, (value) {
      _totalPrice = 0;
      print((int.parse(value.product.price) * (value.qty + 1)));
      return ProductCart(
          product: value.product,
          totalPrice: (int.parse(value.product.price) * (value.qty + 1)),
          qty: value.qty += 1);
    });
    notifyListeners();
  }

  decreaseQty(String key) {
    _products.update(key, (value) {
      print(int.parse(value.product.price) * (value.qty - 1));
      _totalPrice = 0;
      return ProductCart(
          product: value.product,
          totalPrice: int.parse(value.product.price) * (value.qty - 1),
          qty: value.qty -= 1);
    });
    notifyListeners();
  }

  addProduct(ProductCart product) {
    if (_products.containsKey(product.product.code)) {
      print(_products.containsKey(product.product.code));
      _products.update(
          product.product.code,
          (value) => ProductCart(
              product: value.product,
              totalPrice: (int.parse(product.product.price) * (value.qty + 1)),
              qty: value.qty += 1));
    } else {
      _products.putIfAbsent(product.product.code, () => product);
    }
    notifyListeners();
  }

  deleteProduct(String key) {
    _totalPrice = 0;
    _products.remove(key);
    notifyListeners();
  }

  clearCart() {
    _products.clear();
    _totalPrice = 0;
    notifyListeners();
  }
}
