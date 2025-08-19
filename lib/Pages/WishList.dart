import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopping_cart/Pages/Cart.dart';
import 'package:shopping_cart/Pages/ShoppingModel.dart';

class Wishlist extends StatelessWidget {
  const Wishlist({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Wishlist'),
        actions: [
          IconButton(
            icon: Icon(Icons.shopping_cart_rounded),
                tooltip: 'Cart',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Cart()),
                  );
                },
          )
        ],),
      body: Consumer<ShoppingModel>(
        builder: (context, ShoppingModel, _) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: ShoppingModel.wishlist.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.favorite_border,
                          color: Colors.grey,
                          size: 80,
                        ),
                        SizedBox(height: 5),
                        Text(
                          'No Items in Wishlist',
                          style: TextStyle(color: Colors.grey, fontSize: 20),
                        ),
                      ],
                    ),
                  )
                : ListView.separated(
                    separatorBuilder: (context, index) => SizedBox(height: 10),
                    itemCount: ShoppingModel.wishlist.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                          side: BorderSide(color: Colors.grey.shade300),
                        ),
                        key: ValueKey(ShoppingModel.wishlist[index].title),
                        title: Text(ShoppingModel.wishlist[index].title),
                        subtitle: Text(
                          "\$" + ShoppingModel.wishlist[index].price.toString(),
                        ),
                        leading: Icon(
                          Icons.favorite,
                          color: Colors.red,
                          size: 30,
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.delete_outline),
                              tooltip: 'Remove',
                              onPressed: () => ShoppingModel.removeFromWishlist(
                                ShoppingModel.wishlist[index],
                              ),
                            ),
                            IconButton(
                              tooltip: 'Add to Cart',
                              icon:
                                  ShoppingModel.cart.contains(
                                    ShoppingModel.wishlist[index],
                                  )
                                  ? const Icon(Icons.check, color: Colors.green)
                                  : const Icon(Icons.add),
                              onPressed: () {
                                if (!ShoppingModel.cart.contains(
                                  ShoppingModel.wishlist[index],
                                )) {
                                  ShoppingModel.addToCart(
                                    ShoppingModel.wishlist[index],
                                  );
                                }
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          );
        },
      ),
    );
  }
}
