import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:myappshirts/models/product.dart';
import 'package:myappshirts/services/product_firestore_service.dart';

class ProductController extends GetxController {
  final RxList<Product> _allProducts = <Product>[].obs;
  final RxList<Product> _fillteredProdcuts = <Product>[].obs;
  final RxList<Product> _featuredProducts = <Product>[].obs;
  final RxList<Product> _saleProducts = <Product>[].obs;
  final RxList<String> _categories = <String>[].obs;
  final RxBool _isLoading = false.obs;
  final RxBool _hasError = false.obs;
  final RxString _errorMessage = ''.obs;
  final RxString _selectedCategory = 'All'.obs;
  final RxString _serchQuery = ''.obs;

  // Getters
  List<Product> get allProducts => _allProducts;
  List<Product> get fillteredProducts => _fillteredProdcuts;
  List<Product> get featuredProducts => _featuredProducts;
  List<Product> get saleProducts => _saleProducts;
  List<String> get categories => _categories;
  bool get isLoading => _isLoading.value;
  bool get hasError => _hasError.value;
  String get errorMessage => _errorMessage.value;
  String get selectedCategory => _selectedCategory.value;
  String get searchQuery => _serchQuery.value;

  @override
  void onInit() {
    super.onInit();
    _selectedCategory.value = 'All'; // initialize with 'All' selected
    loadProduct();
  }

  // Load products from Firestore
  Future<void> loadProduct() async {
    _isLoading.value = true;
    _hasError.value = false;

    try {
      final product = await ProductFirestoreService.getAllCategories();

      // Set products from Firestore
      _allProducts.value = products;
      _fillteredProdcuts.value = products;

      //Load other product lists
      await loadFeaturedProducts();
      await loadSaleProducts();
      await loadCategories();
    } catch (e) {
      _hasError.value = true;
      _errorMessage.value = 'Failed to load products. Please try again.';
      print('Error loading products: $e');

      // Clear product lists on error
      _allProducts.value = [];
      _fillteredProdcuts.value = [];
    } finally {
      _isLoading.value = false;
    }
  }

  // Load featured products
  Future<void> loadFeaturedProducts() async {
    try {
      final featured = await ProductFirestoreService.getFeaturedProducts();
      _featuredProducts.value = featured;
    } catch (e) {
      print('Error loading featured products: $e');
    }
  }

  // Load sale products
  Future<void> loadSaleProducts() async {
    try {
      final sale = await ProductFirestoreService.getSaleProducts();
      _saleProducts.value = sale;
    } catch (e) {
      print('Error loading sale products: $e');
    }
  }

  // Load sale products
  Future<void> loadCategories() async {
    try {
      final catsgories = await ProductFirestoreService.getAllCategories();
      _categories.value = ['All', ...catsgories];
    } catch (e) {
      print('Error loading categories: $e');
    }
  }

  // Filter products by category
  void filterByCategory(String category) {
    _selectedCategory.value = category;
    _applyFilters();
    update(); // Notify GetBuilder widgets
  }

  // Search products
  void searchProducts(String query) {
    _serchQuery.value = query;
    _applyFilters();
    update(); // Notify GetBuilder widgets
  }

  // Reset filters
  void resetFilters() {
    _selectedCategory.value = 'All';
    _serchQuery.value = '';
    _fillteredProdcuts.value = List<Product>.from(_allProducts);
    update(); // Notify GetBuilder widgets
  }

  // clear search
  void clearSearch() {
    _serchQuery.value = '';
    _applyFilters();
    update(); // Notify GetBuilder widgets
  }

  // Apply filters to products
  void _applyFilters() {
    List<Product> filtered = List<Product>.from(_allProducts);

    // Apply category filter
    if (_selectedCategory.value != 'All' &&
        _selectedCategory.value.isNotEmpty) {
      final selectedCat = _selectedCategory.value.toLowerCase();
      filtered = filtered.where((products) {
        final productCat = products.category.toLowerCase();

        // Handle special category
        if (selectedCat == 'home & living' || selectedCat == 'home') {
          return productCat == 'home' || productCat == ' home & living';
        }
        if (selectedCat == 'sports & fitness' || selectedCat == 'sports') {
          return productCat == 'home' || productCat == ' sports & fitness';
        }

        // Match exact category name or display name
        return productCat == selectedCat ||
            productCat.contains(selectedCat) ||
            selectedCat.contains(productCat);
      }).toList();

      print('Filtered by category: ${_selectedCategory.value}');
      print('Found ${filtered.length} products in category .');
      print(
        'Available categories in products: ${_allProducts.map((p) => p.category).toSet()}',
      );
    } else {
      // "All" selected - show all products
      print('No category filter applied: ${_allProducts.length}');
    }

    // Apply search filter
    if (_serchQuery.value.isNotEmpty) {
      final query = _serchQuery.value.toLowerCase();
      filtered = filtered
          .where(
            ((product) =>
                product.name.toLowerCase().contains(query) ||
                product.category.toLowerCase().contains(query) ||
                product.description.toLowerCase().contains(query) ||
                product.brand?.toLowerCase().contains(query) == false),
          )
          .toList();
    }
    _fillteredProdcuts.value = filtered;
    print('Total products after filtering: ${filtered.length}');
  }

  // Get product by category
  Future<List<Product>> getProductsByCategory(String category) async {
    try {
      return await ProductFirestoreService.getProductsByCategory(category);
    } catch (e) {
      print('Error getting products by category: $e');
      return [];
    }
  }

  // Search products in Firestore
  Future<List<Product>> searchProductsInFirestore(String query) async {
    try {
      return await ProductFirestoreService.searchProducts(query);
    } catch (e) {
      print('Error searching products in Firestore: $e');
      return [];
    }
  }

  // Get product by ID
  Future<Product?> getProductById(String productId) async {
    try {
      return await ProductFirestoreService.getProductById(productId);
    } catch (e) {
      print('Error fetching product by ID: $e');
      return null;
    }
  }

  // Refresh products
  Future<void> refreshProducts() async {
    await loadProduct();
  }

  // clear  filters
  void clearFilters() {
    _selectedCategory.value = 'All';
    _serchQuery.value = '';
    _featuredProducts.value = _allProducts;
  }

  // Get products for display
  List<Product> getDisplayProducts() {
    // if 'All is selected, return all products
    if (_selectedCategory.value == 'All') {
      return _allProducts;
    }

    // otherwise, show filtered products
    return _fillteredProdcuts;
  }
}
