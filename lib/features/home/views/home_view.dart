import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:gap/gap.dart';
import 'package:huungry/core/constants/app_colors.dart';
import 'package:huungry/features/cart/providers/cart_provider.dart';
import 'package:huungry/features/home/widgets/card_item.dart';
import 'package:huungry/shared/custom_text.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  String selectedCategory = "All";

  final List<Map<String, String>> foodItems = [
    {
      "image": "https://images.unsplash.com/photo-1606755962773-0c1c9c52a4d5",
      "text": "Cheese Burger",
      "desc": "Juicy grilled beef with cheese",
      "rate": "4.8",
      "category": "Burger"
    },
    {
      "image": "https://images.unsplash.com/photo-1601924582971-6e7e13f8c55b",
      "text": "Chicken Pizza",
      "desc": "Crispy crust with chicken toppings",
      "rate": "4.7",
      "category": "Pizza"
    },
    {
      "image": "https://images.unsplash.com/photo-1600891964599-f61ba0e24092",
      "text": "French Fries",
      "desc": "Crispy potato fries with sauce",
      "rate": "4.5",
      "category": "Drinks"
    },
    {
      "image": "https://images.unsplash.com/photo-1504674900247-0877df9cc836",
      "text": "Fresh Salad",
      "desc": "Healthy greens with dressing",
      "rate": "4.6",
      "category": "Salads"
    },
  ];

  List<Map<String, String>> get filteredFoodItems {
    if (selectedCategory == "All") return foodItems;
    return foodItems
        .where((item) => item["category"] == selectedCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Greeting + Profile
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const CustomText(
                    text: "Hello, Moses 👋",
                    size: 22,
                    weight: FontWeight.bold,
                  ),
                  const CircleAvatar(
                    radius: 25,
                    backgroundImage: NetworkImage(
                     "https://i.pravatar.cc/150?img=5 site:pravatar.cc",
                    ),
                  ),
                ],
              ),
              const Gap(20),

              // Search bar
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    icon: Icon(Icons.search, color: Colors.grey),
                    hintText: "Search your favorite food...",
                    border: InputBorder.none,
                  ),
                ),
              ),
              const Gap(25),

              // Popular Categories
              const CustomText(
                text: "Popular Categories",
                size: 18,
                weight: FontWeight.w600,
              ),
              const Gap(10),
              SizedBox(
                height: 100,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  children: [
                    categoryItem("All", Icons.list, selectedCategory, () {
                      setState(() {
                        selectedCategory = "All";
                      });
                    }),
                    categoryItem("Burger", Icons.lunch_dining, selectedCategory,
                            () {
                          setState(() {
                            selectedCategory = "Burger";
                          });
                        }),
                    categoryItem("Pizza", Icons.local_pizza, selectedCategory,
                            () {
                          setState(() {
                            selectedCategory = "Pizza";
                          });
                        }),
                    categoryItem("Drinks", Icons.local_drink, selectedCategory,
                            () {
                          setState(() {
                            selectedCategory = "Drinks";
                          });
                        }),
                    categoryItem("Desserts", Icons.cake, selectedCategory, () {
                      setState(() {
                        selectedCategory = "Desserts";
                      });
                    }),
                    categoryItem("Salads", Icons.rice_bowl, selectedCategory, () {
                      setState(() {
                        selectedCategory = "Salads";
                      });
                    }),
                  ],
                ),
              ),
              const Gap(25),

              // Recommended Food
              const CustomText(
                text: "Recommended for you",
                size: 18,
                weight: FontWeight.w600,
              ),
              const Gap(15),

              // Food Items List
              Consumer<CartProvider>(
                builder: (context, cart, _) {
                  return ListView.builder(
                    itemCount: filteredFoodItems.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final item = filteredFoodItems[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: CardItem(
                          image: item['image']!,
                          text: item['text']!,
                          desc: item['desc']!,
                          rate: item['rate']!,
                          onAdd: () {
                            cart.addItem(item);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content:
                                Text("${item['text']} added to cart"),
                              ),
                            );
                          },
                          buttonText: "Add",
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget categoryItem(
      String title, IconData icon, String selectedCategory, VoidCallback onTap) {
    bool isSelected = selectedCategory == title;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        width: 90,
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary
              : AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: AppColors.primary.withOpacity(0.3)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: isSelected ? Colors.white : AppColors.primary),
            const Gap(8),
            CustomText(
              text: title,
              size: 14,
              weight: FontWeight.w500,
              color: isSelected ? Colors.white : AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }
}
