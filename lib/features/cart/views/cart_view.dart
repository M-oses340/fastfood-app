import 'package:flutter/material.dart';
import 'package:huungry/features/cart/widgets/cart_item.dart'; // Corrected import
import 'package:huungry/shared/custom_text.dart';

class MenuView extends StatefulWidget {
  const MenuView({super.key});

  @override
  State<MenuView> createState() => _MenuViewState();
}

class _MenuViewState extends State<MenuView> {
  final List<Map<String, String>> menuItems = [
    {
      'image': 'assets/test/test.png',
      'text': 'Cheeseburger',
      'desc': 'Wendy\'s Burger',
      'rate': '4.9',
    },
    {
      'image': 'assets/test/test2.png',
      'text': 'Cheeseburger',
      'desc': 'Wendy\'s Burger',
      'rate': '4.9',
    },
    {
      'image': 'assets/test/test3.png',
      'text': 'Cheeseburger',
      'desc': 'Wendy\'s Burger',
      'rate': '4.9',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        toolbarHeight: 80,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.white,
        title: Row(
          children: [
            const Text('Hello, Rich Sonic', style: TextStyle(color: Colors.grey)),
            const Spacer(),
            const CircleAvatar(
              backgroundImage: AssetImage('assets/profile_image.png'), // Replace with actual image
            ),
          ],
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Row(
                  children: const [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 5),
                      child: Text('All', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 5),
                      child: Text('Combo'),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 5),
                      child: Text('Sliders'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: ListView.builder(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.only(bottom: 70, top: 10), // Padding to avoid overlap with bottom nav
            itemCount: menuItems.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: CartItem( // Using CartItem
                  image: menuItems[index]['image'] ?? '',
                  text: menuItems[index]['text'] ?? '',
                  desc: menuItems[index]['desc'] ?? '',
                  rate: menuItems[index]['rate'] ?? '',
                  number: '0', // Not used in menu, but required by CartItem
                  onAdd: () {}, // Placeholder, not functional in menu
                  onMin: () {}, // Placeholder
                  onRemove: () {}, // Placeholder
                ),
              );
            },
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          height: 70,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.teal[700],
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            boxShadow: [
              BoxShadow(
                blurRadius: 20,
                offset: const Offset(0, -2),
                color: Colors.grey.shade400.withOpacity(0.6),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(icon: const Icon(Icons.home, color: Colors.white), onPressed: () {}),
              IconButton(icon: const Icon(Icons.shopping_cart, color: Colors.white), onPressed: () {}),
              IconButton(icon: const Icon(Icons.history, color: Colors.white), onPressed: () {}),
              IconButton(icon: const Icon(Icons.person, color: Colors.white), onPressed: () {}),
            ],
          ),
        ),
      ),
    );
  }
}