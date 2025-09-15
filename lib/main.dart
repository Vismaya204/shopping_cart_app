import 'package:cart/controller/cartprovider.dart';
import 'package:cart/controller/wishlistprovider.dart';
import 'package:cart/screen/productlist.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(providers: [
      ChangeNotifierProvider(create: (context) => CartProvidercontroller(),),ChangeNotifierProvider(create: (context) => WishlistProvider(),)
    ],
      child: MaterialApp(
        home: Productscreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
