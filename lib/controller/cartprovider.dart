import 'package:flutter/material.dart';
import 'package:cart/model/productmodel.dart';

class CartProvidercontroller extends ChangeNotifier {
  final List<Productmodel> _productlist = [];
  List<Productmodel> get productlist => _productlist;
  int get itemcount => _productlist.length;

  void AddtoCart(Productmodel product) {
    final index = _productlist.indexWhere((p) => p.id == product.id);
    if (index >= 0) {
      _productlist[index].quntity++;
    } else {
      _productlist.add(
        Productmodel(
          id: product.id,
          name: product.name,
          price: product.price,
          image: product.image,
        ),
      );
    }
    notifyListeners();
  }

  void Increment(Productmodel product) {
    product.quntity++;
    notifyListeners();
  }

  void Decrement(Productmodel product) {
    if (product.quntity > 1) {
      product.quntity--;
    } else {
      _productlist.remove(product);
      notifyListeners();
    }
  }

  double get Totalamount =>
      _productlist.fold(0, (sum, item) => sum + item.price * item.quntity);
   void ClearCart() {
    _productlist.clear(); 
    notifyListeners();    
  }
    
      
      
}
