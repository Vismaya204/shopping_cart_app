import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cart/controller/cartprovider.dart';

class Cardscreen extends StatelessWidget {
  const Cardscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<CartProvidercontroller>(
        builder: (context, value, child) => Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: value.productlist.length,
                itemBuilder: (context, index) {
                  final item = value.productlist[index];
                  return ListTile(
                    leading: Image.network(item.image),
                    title: Text(item.name),
                    subtitle: Text("${item.price}x${item.quntity}"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () => Provider.of<CartProvidercontroller>(
                            context,
                            listen: false,
                          ).Decrement(item),
                          icon: Icon(Icons.remove),
                        ),
                        SizedBox(width: 40),
                        IconButton(
                          onPressed: () => Provider.of<CartProvidercontroller>(
                            context,
                            listen: false,
                          ).Increment(item),
                          icon: Icon(Icons.add),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "Amount:${value.Totalamount}",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.purple,
                    ),
                  ),
                ),

                SizedBox(width: 70),

                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {
                     showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      contentPadding: EdgeInsets.zero,
                      content: Column(
                        mainAxisSize: MainAxisSize.min, // ✅ dialog takes only needed space
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
                            child: Image.network(
                              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTaHXxtGZRYOfw_T_X0W8Il52EEF_bSTS70Jg&s",
                              fit: BoxFit.cover,
                              height: 350,
                              width: MediaQuery.of(context).size.width, // ✅ stretch safely
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.all(16.0),
                            child: Text(
                              "Your order has been placed successfully!",
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          SizedBox(height: 10),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.purple,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            onPressed: () {
                              Navigator.of(context).pop();
                              Provider.of<CartProvidercontroller>(context, listen: false)
                  .ClearCart();
                            },
                            child: Text("Ok"),
                          ),
                          SizedBox(height: 10),
                        ],
                      ),
                    ),
                  );
                  
                    },
                    child: Text("CheckOut"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
