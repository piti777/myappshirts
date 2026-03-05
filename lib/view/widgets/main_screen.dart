import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myappshirts/controllers/navigation_controller.dart';
import 'package:myappshirts/controllers/theme_controller.dart';
import 'package:myappshirts/view/account_screen.dart';
import 'package:myappshirts/view/shopping_screen.dart';
import 'package:myappshirts/view/widgets/custom_bottom_navbar.dart';
import 'package:myappshirts/view/widgets/home_screen.dart';
import 'package:myappshirts/view/wishlist_screen.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final NavigationController navigationController = Get.put(
      NavigationController(),
    );
    return GetBuilder<ThemeController>(
      builder: (themeController) => Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          child: Obx(
            () => IndexedStack(
              key: ValueKey(navigationController.currentIndex.value),
              index: navigationController.currentIndex.value,
              children: const [
                HomeScreen(),
                ShoppingScreen(),
                WishlistScreen(),
                AccountScreen(),
              ],
            ),
          ),
        ),
        bottomNavigationBar: const CustomBottomNavbar(),
      ),
    );
  }
}
