import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'shop_provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final shop = Provider.of<ShopProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("سلة المشتريات")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: shop.cartItems.length,
              itemBuilder: (context, index) {
                final item = shop.cartItems[index];
                return ListTile(
                  title: Text(item.name),
                  subtitle: Text("${item.price} ر.س"),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(icon: const Icon(Icons.remove), onPressed: () => shop.updateQuantity(item, false)),
                      Text("${item.quantity}"),
                      IconButton(icon: const Icon(Icons.add), onPressed: () => shop.updateQuantity(item, true)),
                    ],
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text("الإجمالي: ${shop.totalPrice} ر.س", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          )
        ],
      ),
    );
  }
}