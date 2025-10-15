import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../../../shared/custom_text.dart';

class CartItem extends StatelessWidget {
  final String image;
  final String text;
  final String desc;
  final String rate;
  final String number;
  final VoidCallback onAdd;
  final VoidCallback onMin;
  final VoidCallback onRemove;

  const CartItem({
    super.key,
    required this.image,
    required this.text,
    required this.desc,
    required this.rate,
    required this.number,
    required this.onAdd,
    required this.onMin,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isSmall = width < 360;

    return LayoutBuilder(
      builder: (context, constraints) {
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: [
              AspectRatio(
                aspectRatio: 1.2,
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                  child: Image.asset(
                    image,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: Colors.grey[200],
                      child: const Icon(Icons.image_not_supported, color: Colors.grey),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: isSmall ? 8 : 12, vertical: isSmall ? 8 : 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(text: text, size: isSmall ? 14 : 16, weight: FontWeight.w600),
                    const Gap(4),
                    CustomText(
                      text: desc,
                      size: isSmall ? 12 : 13,
                      color: Colors.grey.shade600,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Gap(8),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 18),
                        const Gap(4),
                        CustomText(text: '$rate / 5', size: isSmall ? 12 : 13, weight: FontWeight.w500),
                        const Spacer(),
                        const Icon(Icons.favorite_border, size: 18, color: Colors.grey),
                      ],
                    ),
                    const Gap(12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                iconSize: isSmall ? 18 : 20,
                                onPressed: onMin,
                                icon: const Icon(Icons.remove),
                                splashRadius: 20,
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8),
                                child: CustomText(
                                  text: number,
                                  size: isSmall ? 14 : 16,
                                  weight: FontWeight.w600,
                                ),
                              ),
                              IconButton(
                                iconSize: isSmall ? 18 : 20,
                                onPressed: onAdd,
                                icon: const Icon(Icons.add),
                                splashRadius: 20,
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                          iconSize: isSmall ? 20 : 22,
                          onPressed: onRemove,
                          tooltip: 'Remove item',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}