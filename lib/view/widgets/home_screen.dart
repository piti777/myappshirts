import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myappshirts/controllers/auth_controller.dart';
import 'package:myappshirts/controllers/theme_controller.dart';
import 'package:myappshirts/features/notifications/view/notifications_screen.dart';
import 'package:myappshirts/view/all_products_screen.dart';
import 'package:myappshirts/view/cart_screen.dart';
import 'package:myappshirts/view/widgets/category_chips.dart';
import 'package:myappshirts/view/widgets/costom_search_bar.dart';
import 'package:myappshirts/view/widgets/product_grid.dart';
import 'package:myappshirts/view/widgets/sale_banner.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // header section
            Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundImage: AssetImage('assets/images/avatar.jpg'),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: GetX<AuthController>(
                      builder: (aunthController) => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hello fluke ${aunthController.userName?.split('').first ?? 'User'}',
                            style: TextStyle(color: Colors.grey, fontSize: 14),
                          ),
                          Text(
                            'Good Morning',
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const Spacer(),
                  // notification icon
                  IconButton(
                    onPressed: () => Get.to(() => NotificationsScreen()),
                    icon: Icon(Icons.notifications_outlined),
                  ),
                  //cart button
                  IconButton(
                    onPressed: () => Get.to(() => const CartScreen()),
                    icon: Icon(Icons.shopping_bag_outlined),
                  ),
                  //theme button
                  GetBuilder<ThemeController>(
                    builder: (controller) => IconButton(
                      onPressed: () => controller.toggleTheme(),
                      icon: Icon(
                        controller.isDarkMode
                            ? Icons.dark_mode
                            : Icons.light_mode,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            //search bar
            // const CostomSearchBar(),

            //catgory chips
            const CategoryChips(),

            // sale banner
            // const SaleBanner(),

            // popular products
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'สินค้าขายดี',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  GestureDetector(
                    onTap: () => Get.to(() => const AllProductsScreen()),
                    child: Text(
                      'ดูทั้งหมด',
                      style: TextStyle(color: Theme.of(context).primaryColor),
                    ),
                  ),
                ],
              ),
            ),

            // products grid
            const Expanded(child: ProductGrid()),
          ],
        ),
      ),
    );
  }
}
