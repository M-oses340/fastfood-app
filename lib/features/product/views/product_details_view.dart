import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:huungry/core/constants/app_colors.dart';
import 'package:huungry/features/product/widgets/spicy_slider.dart';
import 'package:huungry/features/product/widgets/topping_card.dart';
import 'package:huungry/shared/custom_button.dart';
import 'package:huungry/shared/custom_text.dart';

class ProductDetailsView extends StatefulWidget {
  final Map<String, String> item; // 👈 Add this
  const ProductDetailsView({super.key, required this.item});

  @override
  State<ProductDetailsView> createState() => _ProductDetailsViewState();
}

class _ProductDetailsViewState extends State<ProductDetailsView> {
  double value = 0.5;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        scrolledUnderElevation: 0.0,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Icon(Icons.arrow_back),
        ),
        title: Text(item['text'] ?? '', style: const TextStyle(color: Colors.black)),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: SingleChildScrollView(
          padding: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🖼 Food image
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.network(
                    item['image'] ?? '',
                    height: 200,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                    const Icon(Icons.broken_image, size: 80, color: Colors.grey),
                  ),
                ),
              ),
              const Gap(20),

              // 🍽 Food details
              CustomText(text: item['text'] ?? '', size: 22, weight: FontWeight.bold),
              const Gap(6),
              CustomText(
                text: item['desc'] ?? '',
                size: 15,
                color: Colors.grey[700],
              ),
              const Gap(10),

              Row(
                children: [
                  CustomText(text: '⭐️ ${item['rate'] ?? '4.8'}', size: 15),
                  const Spacer(),
                  CustomText(
                    text: '\$${item['price'] ?? '0.00'}',
                    size: 22,
                    weight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ],
              ),

              const Gap(30),
              CustomText(text: 'Spice Level', size: 20),
              const Gap(10),
              SpicySlider(
                value: value,
                onChanged: (v) => setState(() => value = v),
              ),

              const Gap(40),
              CustomText(text: 'Toppings', size: 20),
              const Gap(15),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(4, (index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ToppingCard(
                        imageUrl: 'assets/test/tomato.png',
                        title: 'Tomato',
                        onAdd: () {},
                      ),
                    );
                  }),
                ),
              ),

              const Gap(30),
              CustomText(text: 'Side Options', size: 20),
              const Gap(15),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(4, (index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ToppingCard(
                        imageUrl: 'assets/test/tomato.png',
                        title: 'Tomato',
                        onAdd: () {},
                      ),
                    );
                  }),
                ),
              ),

              const Gap(150),
            ],
          ),
        ),
      ),

      bottomSheet: Container(
        height: 120,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade400,
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),

        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // 💰 Total
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CustomText(text: 'Total', size: 15),
                  CustomText(
                    text: '\$${item['price'] ?? '0.00'}',
                    size: 24,
                    weight: FontWeight.bold,
                  ),
                ],
              ),

              // 🛒 Add to Cart
              CustomButton(
                text: 'Add To Cart',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("${item['text']} added to cart!"),
                      backgroundColor: AppColors.primary,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
