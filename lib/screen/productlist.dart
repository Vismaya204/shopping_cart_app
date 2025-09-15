import 'package:cart/controller/wishlistprovider.dart';
import 'package:cart/screen/wishlist.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cart/controller/cartprovider.dart';
import 'package:cart/model/productmodel.dart';
import 'package:cart/screen/cartscreen.dart';

class Productscreen extends StatelessWidget {
  final productlist = [
    Productmodel(
      id: "1",
      name: "Apple",
      price: 40,
      image:
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS3ybhI1FcGRcVjlIvnzm4YLCAXV9caCrtrj-5n3ybAW8N-R59Dzg-Fhxs&s",
    ),
    Productmodel(
      id: "2",
      name: "orange",
      price: 30,
      image:
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSa9_dNX55hpfiC8ouIzASfzMQFmJLD3741IzKXXMcbLS1zb0FOYcSBrmQ&s",
    ),
    Productmodel(
      id: "3",
      name: "kiwi",
      price: 70,
      image:
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQbJkPy7l3QTH214cZoqwGJyUvUa98TDNql1-1jRpwy0Y9qg-NP9dnLeG8&s",
    ),
    Productmodel(
      id: "4",
      name: "banana",
      price: 80,
      image:
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS66_O5dPy3XnCjYYY4_RP15Uo1x6hyI9pJV0zMfwVNcrVg9aYGAWgF2yw&s",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.purple,
        title: Text(
          "Products",
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => WishlistScreen()),
              );
            },
            child: Icon(Icons.favorite_border_outlined, color: Colors.purple),
          ),
          SizedBox(height: 10),
          FloatingActionButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Cardscreen()),
              );
            },
            child: Icon(Icons.add, color: Colors.purple),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: productlist.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Image.network(productlist[index].image),
            title: Text(productlist[index].name),
            subtitle: Text("${productlist[index].price}"),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: () {
                    final wishlistProvider = Provider.of<WishlistProvider>(
                      context,
                      listen: false,
                    );
                    final product = productlist[index];

                    if (wishlistProvider.isInWishlist(product)) {
                      wishlistProvider.removeFromWishlist(product);
                    } else {
                      wishlistProvider.addToWishlist(product);
                    }
                  },
                  icon: Icon(
                    Provider.of<WishlistProvider>(
                          context,
                        ).isInWishlist(productlist[index])
                        ? Icons.favorite
                        : Icons.favorite,
                    color:
                        Provider.of<WishlistProvider>(
                          context,
                        ).isInWishlist(productlist[index])
                        ? Colors.red
                        : Colors.grey,
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(10),
                    ),
                  ),
                  onPressed: () {
                    Provider.of<CartProvidercontroller>(
                      context,
                      listen: false,
                    ).AddtoCart(productlist[index]);
                  },
                  child: Text("add"),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
