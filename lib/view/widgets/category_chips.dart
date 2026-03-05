import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:myappshirts/controllers/category_controller.dart';
import 'package:myappshirts/controllers/product_controller.dart';
import 'package:myappshirts/models/category.dart';
import 'package:myappshirts/utils/app_textstyles.dart';

class CategoryChips extends StatefulWidget {
  const CategoryChips({super.key});

  @override
  State<CategoryChips> createState() => _CategoryChipsState();
}

class _CategoryChipsState extends State<CategoryChips> {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GetBuilder<ProductController>(
      builder: (productController) {
        final categoryController = Get.find<CategoryController>();
        if (categoryController.isLoading) {
          return const SizedBox(
            height: 50,
            child: Center(child: CircularProgressIndicator()),
          );
        }

        if (categoryController.hasError) {
          return SizedBox(
            height: 50,
            child: Center(
              child: Text(
                'Failed to load categories',
                style: TextStyle(color: Colors.grey[600], fontSize: 14),
              ),
            ),
          );
        }

        final categories = categoryController.getCategoriesWithFallback();

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: List.generate(
              categories.length,
              (index) => Padding(
                padding: EdgeInsets.only(right: 12),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  child: ChoiceChip(
                    label: Text(
                      categories[index],
                      style: AppTextstyles.withColor(
                        productController.saleProducts == categories[index]
                            ? AppTextstyles.withWeight(
                                AppTextstyles.bodySmall,
                                FontWeight.w600,
                              )
                            : AppTextstyles.bodySmall,
                        productController.selectedCategory == categories[index]
                            ? Colors.white
                            : isDark
                            ? Colors.grey[300]!
                            : Colors.grey[800]!,
                      ),
                    ),
                    selected:
                        productController.selectedCategory == categories[index],
                    onSelected: (bool selected) {
                      if (selected) {
                        categoryController.selectCategory(categories[index]);
                        productController.filterByCategory(categories[index]);
                      }
                    },
                    selectedColor: Theme.of(context).primaryColor,
                    backgroundColor: isDark
                        ? Colors.grey[800]
                        : Colors.grey[100],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    elevation:
                        productController.selectedCategory == categories[index]
                        ? 2
                        : 0,
                    pressElevation: 0,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 1,
                    ),
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    side: BorderSide(
                      color:
                          productController.selectedCategory ==
                              categories[index]
                          ? Colors.transparent
                          : isDark
                          ? Colors.grey[700]!
                          : Colors.grey[300]!,
                      width: 1,
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
