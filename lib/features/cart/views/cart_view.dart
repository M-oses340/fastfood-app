import 'package:flutter/material.dart';
import 'package:huungry/features/home/widgets/card_item.dart';
import 'package:huungry/shared/custom_text.dart';
import 'package:gap/gap.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> cartItems = [
      {
        "image": "https://images.unsplash.com/photo-1606755962773-0c1c9c52a4d5",
        "text": "Cheese Burger",
        "desc": "Juicy grilled beef with cheese",
        "rate": "4.8"
      },
      {
        "image": "https://images.unsplash.com/photo-1601924582971-6e7e13f8c55b",
        "text": "Chicken Pizza",
        "desc": "Crispy crust with chicken toppings",
        "rate": "4.7"
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const CustomText(
          text: "My Cart 🛒",
          size: 20,
          weight: FontWeight.bold,
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: cartItems.isEmpty
            ? const Center(
          child: CustomText(
            text: "Your cart is empty 😕",
            size: 16,
            color: Colors.grey,
          ),
        )
            : ListView.builder(
          itemCount: cartItems.length,
          itemBuilder: (context, index) {
            final item = cartItems[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: CardItem(
                image: item['image']!,
                text: item['text']!,
                desc: item['desc']!,
                rate: item['rate']!,
              ),
            );
          },
        ),
      ),
    );
  }
}
