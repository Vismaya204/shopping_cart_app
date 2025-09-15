import 'package:cart/model/productmodel.dart';
import 'package:flutter/material.dart';

class WishlistProvider with ChangeNotifier {
  final List<Productmodel> _wishlistItems = [];

  List<Productmodel> get wishlistItems => _wishlistItems;

  void addToWishlist(Productmodel product) {
    if (!_wishlistItems.contains(product)) {
      product.isFavorite = true;
      _wishlistItems.add(product);
      notifyListeners();
    }
  }

  void removeFromWishlist(Productmodel product) {
    product.isFavorite = false;
    _wishlistItems.remove(product);
    notifyListeners();
  }

  bool isInWishlist(Productmodel product) {
    return _wishlistItems.contains(product);
  }
}