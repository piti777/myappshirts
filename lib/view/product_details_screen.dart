import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myappshirts/controllers/cart_controller.dart';
import 'package:myappshirts/controllers/wishilst_controller.dart';
import 'package:myappshirts/models/product.dart';
import 'package:myappshirts/utils/app_textstyles.dart';
import 'package:myappshirts/view/widgets/size_selector.dart';
import 'package:share_plus/share_plus.dart';

class ProductDetailsScreen extends StatefulWidget {
  final Product product;
  const ProductDetailsScreen(this.product, {super.key});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  String? selectedSize;

  @override
  void initState() {
    super.initState();
    // Initialize with first available size if product has sizes
    final availableSize = _getAvailableSizes();
    if (availableSize.isNotEmpty) {
      selectedSize = availableSize.first;
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final screenHeight = screenSize.height;
    final screenWidth = screenSize.width;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(
            Icons.arrow_back,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        title: Text(
          'รายละเอียด',
          style: AppTextstyles.withColor(
            AppTextstyles.h3,
            isDark ? Colors.white : Colors.black,
          ),
        ),
        actions: [
          // share button
          IconButton(
            onPressed: () => _shareProduct(
              context,
              widget.product.name,
              widget.product.description,
            ),
            icon: Icon(
              Icons.share,
              color: isDark ? Colors.white : Colors.black,
            ),
          ),
          // delete button
          IconButton(
            onPressed: () {
              debugPrint(
                'Delete button pressed for product: ${widget.product.id}',
              );
              _showDeleteConfirmation(context);
            },
            icon: Icon(
              Icons.delete_outline,
              color: isDark ? Colors.white : Colors.black,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                // image
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Image.asset(
                    widget.product.primaryImage,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey[300],
                        child: const Icon(
                          Icons.image_not_supported,
                          size: 30,
                          color: Colors.grey,
                        ),
                      );
                    },
                    // loadingBuilder: (context, child, loadingProgress) {
                    //   if (loadingProgress == null) return child;
                    //   return Center(
                    //     child: CircularProgressIndicator(
                    //       value: loadingProgress.expectedTotalBytes != null
                    //           ? loadingProgress.cumulativeBytesLoaded /
                    //                 loadingProgress.expectedTotalBytes!
                    //           : null,
                    //     ),
                    //   );
                    // },
                  ),
                ),

                // favorite button
                Positioned(
                  right: screenWidth * 0.04,
                  top: screenWidth * 0.04,
                  child: GetBuilder<WishilstController>(
                    id: 'wishlist_${widget.product.id}',
                    builder: (wishilstController) {
                      final isInWishlist = wishilstController
                          .isProductInWishlist(widget.product.id);
                      return IconButton(
                        icon: Icon(
                          isInWishlist ? Icons.favorite : Icons.favorite_border,
                          color: isInWishlist
                              ? Theme.of(context).primaryColor
                              : isDark
                              ? Colors.white
                              : Colors.black,
                        ),
                        onPressed: () {
                          wishilstController.toggleWishlistStatus(
                            widget.product,
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),

            // product details
            Padding(
              padding: EdgeInsets.all(screenWidth * 0.04),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          widget.product.name,
                          style: AppTextstyles.withColor(
                            AppTextstyles.h2,
                            Theme.of(context).textTheme.headlineMedium!.color!,
                          ),
                        ),
                      ),
                      Column(
                        children: [
                          Text(
                            '\$${widget.product.price.toStringAsFixed(2)}',
                            style: AppTextstyles.withColor(
                              AppTextstyles.h2,
                              Theme.of(
                                context,
                              ).textTheme.headlineMedium!.color!,
                            ),
                          ),
                          if (widget.product.oldPrice != null &&
                              widget.product.oldPrice! >
                                  widget.product.price) ...[
                            Text(
                              '\$${widget.product.oldPrice!.toStringAsFixed(2)}',
                              style:
                                  AppTextstyles.withColor(
                                    AppTextstyles.bodySmall,
                                    isDark
                                        ? Colors.grey[400]!
                                        : Colors.grey[600]!,
                                  ).copyWith(
                                    decoration: TextDecoration.lineThrough,
                                  ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                '${widget.product.discountPercentage}% OFF',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),

                  Row(
                    children: [
                      Text(
                        widget.product.category,
                        style: AppTextstyles.withColor(
                          AppTextstyles.bodyMedium,
                          isDark ? Colors.grey[400]! : Colors.grey[600]!,
                        ),
                      ),
                      if (widget.product.brand != null) ...[
                        Text(
                          '.',
                          style: AppTextstyles.withColor(
                            AppTextstyles.bodyMedium,
                            isDark ? Colors.grey[400]! : Colors.grey[600]!,
                          ),
                        ),
                        Text(
                          widget.product.brand!,
                          style: AppTextstyles.withColor(
                            AppTextstyles.bodyMedium,
                            Theme.of(context).textTheme.bodyLarge!.color!,
                          ),
                        ),
                      ],
                    ],
                  ),
                  // stock status
                  if (widget.product.stock <= 5 && widget.product.stock > 0)
                    Padding(
                      padding: EdgeInsetsGeometry.only(top: 4),
                      child: Text(
                        'Only ${widget.product.stock} left in stock!',
                        style: AppTextstyles.withColor(
                          AppTextstyles.bodySmall,
                          Colors.red,
                        ),
                      ),
                    )
                  else if (widget.product.stock == 0)
                    Padding(
                      padding: const EdgeInsetsGeometry.only(top: 4),
                      child: Text(
                        '',
                        style: AppTextstyles.withColor(
                          AppTextstyles.bodySmall,
                          Colors.red,
                        ),
                      ),
                    ),
                  // show size selector only if sizes are available
                  if (_getAvailableSizes().isNotEmpty) ...[
                    Text(
                      'เลือกขนาด',
                      style: AppTextstyles.withColor(
                        AppTextstyles.labelMedium,
                        Theme.of(context).textTheme.bodyLarge!.color!,
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.01),
                    //size selector with product sizes
                    SizeSelector(
                      sizes: _getAvailableSizes(),
                      onSizeSelected: (size) {
                        setState(() {
                          selectedSize = size;
                        });
                      },
                    ),
                    SizedBox(height: screenHeight * 0.02),
                  ],

                  SizedBox(height: screenHeight * 0.02),
                  Text(
                    'คำอธิบาย',
                    style: AppTextstyles.withColor(
                      AppTextstyles.bodyLarge,
                      Theme.of(context).textTheme.bodyLarge!.color!,
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.01),
                  Text(
                    widget.product.description,
                    style: AppTextstyles.withColor(
                      AppTextstyles.bodySmall,
                      isDark ? Colors.grey[400]! : Colors.grey[600]!,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      //buttons
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(screenWidth * 0.04),
          child: Row(
            children: [
              Expanded(
                child: GetBuilder<CartController>(
                  builder: (cartController) {
                    final isInCart = cartController.isProductInCart(
                      widget.product.id,
                      selectedSize: selectedSize,
                    );
                    return OutlinedButton(
                      onPressed: widget.product.stock > 0
                          ? () => _addToCart(cartController)
                          : null,
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(
                          vertical: screenHeight * 0.02,
                        ),
                        side: BorderSide(
                          color: isDark ? Colors.white12 : Colors.black12,
                        ),
                      ),
                      child: Text(
                        widget.product.stock > 0
                            ? (isInCart
                                  ? 'อัปเดตตะกร้าสินค้า'
                                  : 'เพิ่มลงในตะกร้า')
                            : 'เพิ่มลงในตะกร้า',
                        style: AppTextstyles.withColor(
                          AppTextstyles.bodyMedium,
                          Theme.of(context).textTheme.bodyLarge!.color!,
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(width: screenWidth * 0.04),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.symmetric(
                      vertical: screenHeight * 0.02,
                    ),
                    backgroundColor: Theme.of(context).primaryColor,
                  ),
                  child: Text(
                    'ซื้อทันที',
                    style: AppTextstyles.withColor(
                      AppTextstyles.bodyMedium,
                      Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Add product to cart
  Future<void> _addToCart(CartController cartController) async {
    // Check if size selection is required
    final availableSizes = _getAvailableSizes();
    if (availableSizes.isNotEmpty && selectedSize == null) {
      Get.snackbar(
        'ขนาดที่ต้องการ',
        'กรุณาเลือกขนาดก่อนเพิ่มลงในตะกร้า',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }

    // add to cart with selected options
    await cartController.addToCart(
      product: widget.product,
      quantity: 1,
      selectedSize: selectedSize,
    );
  }

  // Get available sizes from product specifications
  List<String> _getAvailableSizes() {
    if (widget.product.specifications.containsKey('sizes')) {
      final sizes = widget.product.specifications['sizes'];
      if (sizes is List) {
        return List<String>.from(sizes);
      }
    }
    // Return empty list if no sizes specified (will hide size selelctor)
    return [];
  }

  // share product
  Future<void> _shareProduct(
    BuildContext context,
    String productName,
    String description,
  ) async {
    // get the render box for share position origin (required for ipad)
    final box = context.findRenderObject() as RenderBox?;

    const String shopLink = 'https://yourshop.com/product/cotton-tshirt';
    final String shareMessage = '$description\n\nshop now: $shopLink';

    try {
      final ShareResult result = await Share.share(
        shareMessage,
        subject: productName,
        sharePositionOrigin: box!.localToGlobal(Offset.zero) & box.size,
      );
      if (result.status == ShareResultStatus.success) {
        debugPrint('ขอบคุณที่แบ่งปัน!');
      }
    } catch (e) {
      debugPrint('การแบ่งปันข้อผิดพลาด: $e');
    }
  }

  // Show delete confirmation dialog
  Future<void> _showDeleteConfirmation(BuildContext context) async {
    debugPrint('Show delete confirmation dialog');
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final bool? confirm = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'ยืนยันการลบ',
            style: AppTextstyles.withColor(
              AppTextstyles.h3,
              isDark ? Colors.white : Colors.black,
            ),
          ),
          content: Text(
            'คุณแน่ใจหรือไม่ว่าต้องการลบสินค้า "${widget.product.name}" ออกจากระบบ?',
            style: AppTextstyles.withColor(
              AppTextstyles.bodyMedium,
              isDark ? Colors.grey[400]! : Colors.grey[600]!,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                debugPrint('Cancel delete');
                Navigator.of(context).pop(false);
              },
              child: Text(
                'ยกเลิก',
                style: AppTextstyles.withColor(
                  AppTextstyles.bodyMedium,
                  isDark ? Colors.grey[400]! : Colors.grey[600]!,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                debugPrint('Confirm delete');
                Navigator.of(context).pop(true);
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: Text(
                'ลบ',
                style: AppTextstyles.withColor(
                  AppTextstyles.bodyMedium,
                  Colors.white,
                ),
              ),
            ),
          ],
        );
      },
    );

    debugPrint('Dialog result: $confirm');
    if (confirm == true) {
      await _deleteProduct();
    }
  }

  // Delete product
  Future<void> _deleteProduct() async {
    debugPrint('Start deleting product: ${widget.product.id}');

    // Show loading
    Get.dialog(
      const Center(child: CircularProgressIndicator()),
      barrierDismissible: false,
    );

    try {
      await Product.deleteProduct(widget.product.id);
      debugPrint('Product deleted successfully');

      // Close loading
      Get.back();

      Get.snackbar(
        'สำเร็จ',
        'ลบสินค้าเรียบร้อยแล้ว',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );

      // Go back to previous screen
      Navigator.of(context).pop();
    } catch (e) {
      debugPrint('Error deleting product: $e');

      // Close loading
      Get.back();

      String errorMessage = e.toString().replaceAll('Exception: ', '');

      Get.snackbar(
        'ไม่สามารถลบได้',
        errorMessage,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
      );
    }
  }
}
