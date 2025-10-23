import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:huungry/features/home/widgets/card_item.dart';
import 'package:huungry/features/cart/providers/cart_provider.dart';
import 'package:huungry/shared/custom_text.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const CustomText(
          text: "My Cart 🛒",
          size: 20,
          weight: FontWeight.bold,
        ),
        centerTitle: true,
        actions: [
          if (cart.items.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_forever),
              onPressed: () {
                cart.clearCart();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Cart cleared')),
                );
              },
            )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: cart.items.isEmpty
            ? const Center(child: Text("Your cart is empty 😕"))
            : Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: cart.items.length,
                itemBuilder: (context, index) {
                  final item = cart.items[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: CardItem(
                      image: item['image']!,
                      text: item['text']!,
                      desc: item['desc']!,
                      rate: item['rate']!,
                      onAdd: () {
                        cart.removeItem(item['text']!);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${item['text']} removed'),
                          ),
                        );
                      },
                      buttonText: "Remove",
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Total (${cart.items.length} items):",
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text(
                  "\$${cart.totalPrice.toStringAsFixed(2)}",
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
