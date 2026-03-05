import 'package:get/get.dart';
import 'package:myappshirts/controllers/auth_controller.dart';
import 'package:myappshirts/models/product.dart';
import 'package:myappshirts/models/wishlist_item.dart';
import 'package:myappshirts/services/wishlist_firestore_service.dart';

class WishilstController extends GetxController {
  final RxList<WishlistItem> _wishlistItems = <WishlistItem>[].obs;
  final RxBool _isLoading = false.obs;
  final RxBool _hasError = false.obs;
  final RxString _errorMessage = ''.obs;
  final RxInt _itemCount = 0.obs;

  // Get authenticated oser ID
  String? get _userId {
    final authController = Get.find<AuthController>();
    return authController.user?.uid;
  }

  // Getters
  List<WishlistItem> get wishlistItems => _wishlistItems;
  bool get isLoading => _isLoading.value;
  bool get hasError => _hasError.value;
  String get errorMessage => _errorMessage.value;
  int get itemCount => _itemCount.value;
  bool get isEmpty => _wishlistItems.isEmpty;

  @override
  void onInit() {
    super.onInit();
    loadWishlistItems();
    _listenToAuthChanges();
  }

  // Listen to authentication changes
  void _listenToAuthChanges() {
    final authController = Get.find<AuthController>();

    // listen to auth state changes
    ever(authController.isLoggedIn.obs, (bool isLoggedIn) {
      if (isLoggedIn) {
        // User signed in, load thir wishlist
        loadWishlistItems();
      } else {
        // User signed out, clear wishlist
        _wishlistItems.clear();
        _itemCount.value = 0;
        update();
      }
    });
  }

  // Load wishlist items from Firestore
  Future<void> loadWishlistItems() async {
    _isLoading.value = true;
    _hasError.value = false;

    try {
      final userId = _userId;
      if (userId == null) {
        _wishlistItems.clear();
        _itemCount.value = 0;
        _hasError.value = true;
        _errorMessage.value = "Please sign in to view your wishlist.";
        return;
      }
      final items = await WishlistFirestoreService.getUserWishlistItems(userId);
      _wishlistItems.value = items;
      _itemCount.value = items.length;
      update(); // Notify UI
    } catch (e) {
      _hasError.value = true;
      _errorMessage.value = "Failed to load wishlist items. Please try again.";
      print("Error loading wishlist items: $e");
    } finally {
      _isLoading.value = false;
    }
  }

  // Add product to wishlist
  Future<bool> addToWishlist(Product product) async {
    try {
      final userId = _userId;
      if (userId == null) {
        Get.snackbar(
          'Authentication Required',
          'Please sign in to add items to your wishlist.',
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 2),
        );
        return false;
      }
      final success = await WishlistFirestoreService.addToWishlist(
        userId: userId,
        productId: product,
      );

      if (success) {
        await loadWishlistItems(); // Reload wishlist items
        update(); // Notify UI
        Get.snackbar(
          'เพิ่มลงในรายการสินค้าที่ต้องการแล้ว',
          '${product.name} ได้ถูกเพิ่มลงในรายการสินค้าที่ต้องการแล้ว',
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 2),
        );
      } else {
        Get.snackbar(
          'ข้อผิดพลาด',
          'ไม่สามารถเพิ่มสินค้าลงในรายการสินค้าที่ต้องการได้',
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 2),
        );
      }

      return success;
    } catch (e) {
      print('เกิดข้อผิดพลาดในการเพิ่มลงในรายการสินค้าที่ต้องการ: $e');
      Get.snackbar(
        'ข้อผิดพลาด',
        'ไม่สามารถเพิ่มสินค้าลงในรายการสินค้าที่ต้องการได้',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );
      return false;
    }
  }

  // Remove product from wishlist
  Future<bool> removeFromWishlist(String productId) async {
    try {
      final userId = _userId;
      if (userId == null) {
        Get.snackbar(
          'ต้องยืนยันตัวตน',
          'เข้าสู่ระบบเพื่อจัดการรายการสินค้าที่ต้องการไม่สำเร็จ',
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 2),
        );
        return false;
      }
      final success = await WishlistFirestoreService.removeFromWishlist(
        userId,
        productId,
      );
      if (success) {
        await loadWishlistItems(); // Reload wishlist
        update(); // Notify UI
        Get.snackbar(
          'ลบออกจากรายการสิ่งที่อยากได้แล้ว',
          'สินค้าชิ้นนี้ถูกลบออกจากรายการสินค้าที่ต้องการแล้ว',
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 2),
        );
      }

      return success;
    } catch (e) {
      print('เกิดข้อผิดพลาดในการลบออกจากรายการสินค้าที่ต้องการ: $e');
      return false;
    }
  }

  // toggle product in wishlist
  Future<bool> toggleWishlistStatus(Product product) async {
    try {
      final userId = _userId;
      if (userId == null) {
        Get.snackbar(
          'Authentication Required',
          'Please sign in to manage your wishlist.',
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 2),
        );
        return false;
      }

      final isInWishlist = isProductInWishlist(product.id);

      // Update UI immediately for experience
      if (isInWishlist) {
        // Optimistically remove from local list
        _wishlistItems.removeWhere((item) => item.productId == product.id);
        _itemCount.value = _wishlistItems.length;
        update(); // Notify all UI
        update(['wishlist_button_${product.id}']); // Notify specific Product UI

        final success = await removeFromWishlist(product.id);
        if (!success) {
          // Revert if failed
          await loadWishlistItems();
        }
        return success;
      } else {
        // Optimistically add to local list (create temporary item)
        final tempItem = WishlistItem(
          id: 'temp_${DateTime.now().millisecondsSinceEpoch}',
          userId: userId,
          productId: product.id,
          product: product,
          addedAt: DateTime.now(),
        );
        _wishlistItems.insert(0, tempItem);
        _itemCount.value = _wishlistItems.length;
        update(); // Notify all UI
        update(['wishlist_button_${product.id}']); // Notify specific Product UI

        final success = await addToWishlist(product);
        if (!success) {
          // Revert if failed
          await loadWishlistItems();
        }
        return success;
      }
    } catch (e) {
      print('Error toggling wishlist status: $e');
      // Revert changes on error
      await loadWishlistItems();
      return false;
    }
  }

  // Check if product is in wishlist
  bool isProductInWishlist(String productId) {
    return _wishlistItems.any((item) => item.productId == productId);
  }

  // Get wishlist item product
  WishlistItem? getWishlistItemByProductId(String productId) {
    try {
      return _wishlistItems.firstWhere((item) => item.productId == productId);
    } catch (e) {
      return null;
    }
  }

  // Clear entire wishlist
  Future<bool> clearWishlist() async {
    try {
      final userId = _userId;
      if (userId == null) {
        Get.snackbar(
          'Authentication Required',
          'Please sign in to manage your wishlist.',
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 2),
        );
        return false;
      }
      final success = await WishlistFirestoreService.clearUserWishlist(userId);
      if (success) {
        _wishlistItems.clear();
        _itemCount.value = 0;
        update(); // Notify UI
        Get.snackbar(
          'Wishlist Cleared',
          'All items removed from  wishlist.',
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 2),
        );
      }

      return success;
    } catch (e) {
      print('Error clearing wishlist: $e');
      return false;
    }
  }

  // Refresh wishlist
  Future<void> refreshWishlist() async {
    await loadWishlistItems();
  }

  //Get products from wishlist
  List<Product> wishlistProducts() {
    return _wishlistItems.map((item) => item.product).toList();
  }
}
