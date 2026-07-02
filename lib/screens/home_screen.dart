import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'shop_provider.dart';
import 'details_screen.dart';
import 'cart_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final shop = Provider.of<ShopProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        title: const Text("Laptop World"),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const CartScreen())),
          )
        ],
      ),
      body: shop.isLoading 
          ? const Center(child: CircularProgressIndicator()) 
          : ListView.builder(
              itemCount: shop.laptops.length,
              itemBuilder: (context, index) {
                final laptop = shop.laptops[index];
                bool isFav = shop.favoriteItems.any((item) => item.name == laptop.name);

                return ListTile(
                  onTap: () async {
                    // Exercise 02: تمرير البيانات واستقبال النتيجة
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => DetailsScreen(laptop: laptop)),
                    );
                    if (result != null) {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(result)));
                    }
                  },
                  leading: const Icon(Icons.laptop_mac),
                  title: Text(laptop.name),
                  subtitle: Text("${laptop.price} ر.س"),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(isFav ? Icons.favorite : Icons.favorite_border, color: Colors.red),
                        onPressed: () => shop.toggleFavorite(laptop),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add_shopping_cart),
                        onPressed: () => shop.addToCart(laptop),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}