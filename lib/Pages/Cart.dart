import 'package:flutter/material.dart';
import 'package:shopping_cart/Pages/ShoppingModel.dart';
import 'package:provider/provider.dart';

class Cart extends StatelessWidget {
  const Cart({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: Consumer<ShoppingModel>(
        builder: (context, ShoppingModel, _) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: ShoppingModel.cart.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.shopping_cart, color: Colors.grey, size: 80),
                        Text(
                          'No Items in Cart',
                          style: TextStyle(color: Colors.grey, fontSize: 20),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: ShoppingModel.cart.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        key: ValueKey(ShoppingModel.cart[index].title),
                        title: Text(ShoppingModel.cart[index].title),
                        subtitle: Text(
                          "\$" + ShoppingModel.cart[index].price.toString(),
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.remove),
                          tooltip: 'Remove',
                          onPressed: () => ShoppingModel.removeFromCart(
                            ShoppingModel.cart[index],
                          ),
                        ),
                      );
                    },
                  ),
          );
        },
      ),
      bottomNavigationBar: Center(
        heightFactor: 2,
        child: Consumer<ShoppingModel>(
          builder: (context, ShoppingModel, _) {
            return ShoppingModel.cart.isEmpty
                ? SizedBox(height: 0)
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Total Price: \$" +
                            ShoppingModel.totalPrice.toStringAsFixed(2),
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      ElevatedButton(
                        child: const Text('Checkout', style: TextStyle(fontSize: 15)),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Thanks for shopping!\nCheckout successful!',
                              ),
                            ),
                          );
                          ShoppingModel.clearCart();
                        },
                      ),
                    ],
                  );
          },
        ),
      ),
    );
  }
}
