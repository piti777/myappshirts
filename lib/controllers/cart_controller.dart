import 'package:get/get.dart';
import 'package:myappshirts/controllers/auth_controller.dart';
import 'package:myappshirts/models/cart_item.dart';
import 'package:myappshirts/models/product.dart';
import 'package:myappshirts/services/cart_firestore_service.dart';

class CartController extends GetxController {
  final RxList<CartItem> _cartItems = <CartItem>[].obs;
  final RxBool _isLoading = false.obs;
  final RxBool _hasError = false.obs;
  final RxString _errorMessage = ''.obs;
  final RxInt _itemCount = 0.obs;
  final RxDouble _subtotal = 0.0.obs;
  final RxDouble _savings = 0.0.obs;
  final RxDouble _shipping = 0.0.obs;
  final RxDouble _total = 0.0.obs;

  // Get authenticated user ID
  String? get _userId {
    final authController = Get.find<AuthController>();
    return authController.user?.uid;
  }

  // Getters
  List<CartItem> get cartItems => _cartItems;
  bool get isLoading => _isLoading.value;
  bool get hasError => _hasError.value;
  String get errorMessage => _errorMessage.value;
  int get itemCount => _itemCount.value;
  double get subtotal => _subtotal.value;
  double get savings => _savings.value;
  double get shipping => _shipping.value;
  double get total => _total.value;
  bool get isEmpty => _cartItems.isEmpty;

  @override
  void onInit() {
    super.onInit();
    loadCartItems();
    _listenToAuthChanges();
  }

  // Listen to authentication changes
  void _listenToAuthChanges() {
    final authController = Get.find<AuthController>();

    // listen to auth state changes
    ever(authController.isLoggedIn.obs, (bool isLoggedIn) {
      if (isLoggedIn) {
        // User signed in, load their cart
        loadCartItems();
      } else {
        // User signed out, clear cart
        _cartItems.clear();
        _itemCount.value = 0;
        _resetTotals();
        update();
      }
    });
  }

  // Reset cart totals
  void _resetTotals() {
    _subtotal.value = 0.0;
    _savings.value = 0.0;
    _shipping.value = _shipping.value;
  }

  // Load cart items from Firestore
  Future<void> loadCartItems() async {
    _isLoading.value = true;
    _hasError.value = false;

    try {
      final userId = _userId;
      if (userId == null) {
        _cartItems.clear();
        _itemCount.value = 0;
        _resetTotals();
        _hasError.value = true;
        _errorMessage.value = "กรุณาเข้าสู่ระบบเพื่อดูตะกร้าสินค้าของคุณ";
        return;
      }

      final items = await CartFirestoreService.getUserCartItems(userId);
      _cartItems.value = items;
      _calcilateTotals();
      update(); // Notify UI
    } catch (e) {
      _hasError.value = true;
      _errorMessage.value = "ไม่สามารถโหลดสินค้าตะกร้าได้ กรุณาลองใหม่อีกครั้ง";
      print("เกิดข้อผิดพลาดในการโหลดรายการในตะกร้าสินค้า: $e");
    } finally {
      _isLoading.value = false;
    }
  }

  // Calculate cart totals
  void _calcilateTotals() {
    double subtotal = 0.0;
    double savings = 0.0;
    int totalItems = 0;

    for (var item in _cartItems) {
      subtotal += item.totalPrice;
      savings += item.savings;
      totalItems += item.quantity;
    }

    _subtotal.value = subtotal;
    _savings.value = savings;
    _itemCount.value = totalItems;
    _total.value = subtotal + _shipping.value;
  }

  // Add product to cart
  Future<bool> addToCart({
    required Product product,
    int quantity = 1,
    String? selectedSize,
    String? selectedColor,
    Map<String, dynamic>? customizations,
    bool showNotification = true,
  }) async {
    try {
      print('=== Adding to cart ===');
      print('Product: ${product.name}');
      print('Product ID: "${product.id}"');
      print('Quantity: $quantity');

      final userId = _userId;
      if (userId == null) {
        print('User not logged in');
        Get.snackbar(
          'ต้องยืนยันตัวตน',
          'กรุณาเข้าสู่ระบบเพื่อเพิ่มสินค้าลงในตะกร้า',
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 2),
        );
        return false;
      }

      // Check stock availability
      if (product.stock < quantity) {
        print('Insufficient stock: ${product.stock} < $quantity');
        Get.snackbar(
          'สินค้ามีไม่เพียงพอ',
          'Only ${product.stock} สินค้ามีพร้อมส่ง',
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 2),
        );
        return false;
      }

      print('Calling CartFirestoreService.addToCart...');
      final success = await CartFirestoreService.addToCart(
        userId: userId,
        product: product,
        quantity: quantity,
        selectedSize: selectedSize,
        selectedColor: selectedColor,
        customizations: customizations,
      );

      print('Add to cart result: $success');

      if (success) {
        print('Reloading cart items...');
        await loadCartItems(); // Refresh cart
        update(); // Notify UI
        if (showNotification) {
          Get.snackbar(
            'เพิ่มลงในตะกร้าแล้ว',
            '${product.name} ถูกเพิ่มลงในตะกร้าแล้ว',
            snackPosition: SnackPosition.BOTTOM,
            duration: const Duration(seconds: 2),
          );
        }
      } else {
        print('Failed to add to cart');
        if (showNotification) {
          Get.snackbar(
            'ข้อผิดพลาด',
            'ไม่สามารถเพิ่มสินค้าลงในตะกร้าได้',
            snackPosition: SnackPosition.BOTTOM,
            duration: const Duration(seconds: 2),
          );
        }
      }

      return success;
    } catch (e) {
      print('Error adding to cart: $e');
      Get.snackbar(
        'ข้อผิดพลาด',
        'เกิดข้อผิดพลาด: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 3),
      );
      return false;
    }
  }

  // Update cart item quantity
  Future<bool> updateCartItemQuantity(
    String cartItemId,
    int newQuantity,
  ) async {
    try {
      final userId = _userId;
      if (userId == null) {
        Get.snackbar(
          'ต้องยืนยันตัวตน',
          'โปรดเข้าสู่ระบบเพื่อจัดการตะกร้าสินค้าของคุณ',
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 2),
        );
        return false;
      }

      //find the cart item  to check stock
      final cartItem = _cartItems.firstWhereOrNull(
        (item) => item.id == cartItemId,
      );

      if (cartItem == null) {
        Get.snackbar(
          'ข้อผิดพลาด',
          'ไม่พบสินค้าในตะกร้า',
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 2),
        );
        return false;
      }

      if (newQuantity > cartItem.product.stock) {
        Get.snackbar(
          ' สินค้ามีไม่เพียงพอ',
          'Only ${cartItem.product.stock} สินค้าที่มีจำหน่าย',
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 2),
        );
        return false;
      }
      final success = await CartFirestoreService.updateCartItemQuantity(
        cartItemId,
        newQuantity,
      );
      if (success) {
        await loadCartItems(); // Refresh cart
        update(); // Notify UI
      }
      return success;
    } catch (e) {
      print('เกิดข้อผิดพลาดในการอัปเดตจำนวนสินค้าในตะกร้า: $e');
      return false;
    }
  }

  // Remove item from cart
  Future<bool> removeFromCart(String cartItemId) async {
    try {
      print('Attempting to remove cart item: "$cartItemId"');
      print('Current cart items count: ${_cartItems.length}');

      // Find cart item by cartItemId
      final cartItem = _cartItems.firstWhereOrNull(
        (item) => item.id == cartItemId,
      );

      if (cartItem == null) {
        print('Cart item not found for id: "$cartItemId"');
        return false;
      }

      print(
        'Found cart item: ${cartItem.product.name} (product: "${cartItem.product.id}", cart: "${cartItem.id}")',
      );

      // Always remove from Firestore using cartItemId (not productId)
      print('Removing from Firestore with cartItemId: ${cartItem.id}');

      final success = await CartFirestoreService.removeFromCart(cartItem.id);

      if (success) {
        // Remove from local list
        _cartItems.remove(cartItem);

        // Recalculate totals
        _calcilateTotals();

        // Force update all listeners
        _cartItems.refresh();
        update();

        print('Cart items after removal: ${_cartItems.length}');

        Get.snackbar(
          'ลบออกจากตะกร้าแล้ว',
          'สินค้าชิ้นนี้ถูกลบออกจากตะกร้าแล้ว',
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 2),
        );
      } else {
        print('Failed to remove from Firestore');
      }

      return success;
    } catch (e) {
      print('เกิดข้อผิดพลาดในการลบสินค้าออกจากตะกร้า: $e');
      return false;
    }
  }

  // Clear entire cart
  Future<bool> clearCart() async {
    try {
      final userId = _userId;
      if (userId == null) {
        Get.snackbar(
          'Authentication Required',
          'Please log in to manage your cart.',
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 2),
        );
        return false;
      }

      final success = await CartFirestoreService.clearUserCart(userId);

      if (success) {
        _cartItems.clear();
        _itemCount.value = 0;
        _resetTotals();
        update(); // Notify UI
        Get.snackbar(
          'รถเข็นถูกเคลียร์แล้ว',
          'สินค้าทั้งหมดถูกลบออกจากตะกร้าสินค้าของคุณแล้ว',
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 2),
        );
      }

      return success;
    } catch (e) {
      print('เกิดข้อผิดพลาดในการล้างตะกร้าสินค้า: $e');
      return false;
    }
  }

  // Check if ptoduct is in cart
  bool isProductInCart(String productId, {String? selectedSize}) {
    return _cartItems.any(
      (item) =>
          item.product.id == productId &&
          (selectedSize == null || item.selectedSize == selectedSize),
    );
  }

  // Get cart item by product
  CartItem? getCartItem(String productId, {String? selectedSize}) {
    try {
      return _cartItems.firstWhere(
        (item) =>
            item.product.id == productId &&
            (selectedSize == null || item.selectedSize == selectedSize),
      );
    } catch (e) {
      return null;
    }
  }

  //Refresh cart
  Future<void> refreshCart() async {
    await loadCartItems();
  }
}
