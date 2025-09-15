import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cart/controller/wishlistprovider.dart';

class WishlistScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final wishlist = Provider.of<WishlistProvider>(context).wishlistItems;

    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.purple,
      title: Text("Wishlist",style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold,color: Colors.white),)),
      body: wishlist.isEmpty
          ? Center(child: Text("Your wishlist is empty"))
          : ListView.builder(
              itemCount: wishlist.length,
              itemBuilder: (context, index) {
                final product = wishlist[index];
                return ListTile(
                  leading: Image.network(product.image),
                  title: Text(product.name),
                  subtitle: Text("₹${product.price}"),
                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      Provider.of<WishlistProvider>(context, listen: false)
                          .removeFromWishlist(product);
                    },
                  ),
                );
              },
            ),
    );
  }
}