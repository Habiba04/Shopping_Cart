import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopping_cart/Pages/Cart.dart';
import 'package:shopping_cart/Pages/ShoppingModel.dart';
import 'package:shopping_cart/Pages/WishList.dart';

class Catalog extends StatelessWidget {
  const Catalog({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catalog'),
        actions: [
          IconButton(
            icon: Icon(Icons.favorite),
            tooltip: 'Wishlist',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Wishlist()),
              );
            },
          ),
          Stack(
            children: [
              IconButton(
                icon: Icon(Icons.shopping_cart_rounded),
                tooltip: 'Cart',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Cart()),
                  );
                },
              ),
              Consumer<ShoppingModel>(
                builder: (context, ShoppingModel, _) {
                  return Positioned(
                    top: 2,
                    left: 5,
                    child: CircleAvatar(
                      radius: 8,
                      backgroundColor: Colors.red,
                      child: Text(
                        ShoppingModel.cart.length.toString(),
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
      body: Consumer<ShoppingModel>(
        builder: (context, ShoppingModel, _) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: ListView.separated(
              separatorBuilder: (context, index) => SizedBox(height: 10),
              itemCount: ShoppingModel.catalog.length,
              itemBuilder: (context, index) {
                return ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: BorderSide(color: Colors.grey.shade300),
                  ),
                  key: ValueKey(ShoppingModel.catalog[index].title),
                  title: Text(ShoppingModel.catalog[index].title),
                  subtitle: Text(
                    "\$" + ShoppingModel.catalog[index].price.toString(),
                  ),
                  leading: Icon(Icons.shopping_bag_outlined),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () {
                          if (!ShoppingModel.wishlist.contains(
                            ShoppingModel.catalog[index],
                          )) {
                            ShoppingModel.addToWishlist(
                              ShoppingModel.catalog[index],
                            );
                          }
                          else {
                            ShoppingModel.removeFromWishlist(
                              ShoppingModel.catalog[index],
                            );
                          }
                        },
                        tooltip: 'Favorites',
                        icon:
                            ShoppingModel.wishlist.contains(
                              ShoppingModel.catalog[index],
                            )
                            ? const Icon(Icons.favorite, color: Colors.red)
                            : const Icon(Icons.favorite_outline),
                      ),
                      IconButton(
                        tooltip: 'Add to cart',
                        icon:
                            ShoppingModel.cart.contains(
                              ShoppingModel.catalog[index],
                            )
                            ? const Icon(Icons.check, color: Colors.green)
                            : const Icon(Icons.add_shopping_cart_outlined),
                        onPressed: () {
                          if (!ShoppingModel.cart.contains(
                            ShoppingModel.catalog[index],
                          )) {
                            ShoppingModel.addToCart(
                              ShoppingModel.catalog[index],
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
