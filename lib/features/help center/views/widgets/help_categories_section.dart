import 'package:flutter/material.dart';
import 'package:myappshirts/features/help%20center/views/widgets/Category_card.dart';
import 'package:myappshirts/utils/app_textstyles.dart';

class HelpCategoriesSection extends StatelessWidget {
  const HelpCategoriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      {'icon': Icons.local_shipping_outlined, 'title': 'Shipping'},
      {'icon': Icons.payment_outlined, 'title': 'Payment'},
      {'icon': Icons.assignment_return_outlined, 'title': 'Returns'},
      {'icon': Icons.shopping_bag_outlined, 'title': 'Orders'},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Help Categories',
            style: AppTextstyles.withColor(
              AppTextstyles.h3,
              Theme.of(context).textTheme.bodyLarge!.color!,
            ),
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1.5,
            ),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              return CategoryCard(
                icon: categories[index]['icon'] as IconData,
                title: categories[index]['title'] as String,
              );
            },
          ),
        ],
      ),
    );
  }
}
