import 'package:get/get.dart';
import 'package:myappshirts/models/category.dart';
import 'package:myappshirts/services/category_firestore_service.dart';

class CategoryController extends GetxController {
  final RxList<Category> _categories = <Category>[].obs;
  final RxBool _isLoading = false.obs;
  final RxBool _hasError = false.obs;
  final RxString _errorMessage = ''.obs;
  final Rx<Category?> _selectedCategory = Rx<Category?>(null);

  // Getters
  List<Category> get categories => _categories;
  bool get isLoading => _isLoading.value;
  bool get hasError => _hasError.value;
  String get errorMessage => _errorMessage.value;
  Category? get selectedCategory => _selectedCategory.value;

  // Get categories for display (with "All" option)
  List<String> get categoryNames {
    final names = ['All'];
    names.addAll(_categories.map((c) => c.name));
    return names;
  }

  @override
  void onInit() {
    super.onInit();
    loadCategories();
  }

  // Load categories from Firestore
  Future<void> loadCategories() async {
    _isLoading.value = true;
    _hasError.value = false;

    try {
      final Categories = await CategoryFirestoreService.getAllCategories();
      _categories.value = Categories;
    } catch (e) {
      _hasError.value = true;
      _errorMessage.value = "Failed to load categories. Please try again.";
      print("Error loading categories: $e");

      // Vlear categories on error
      _categories.value = [];
    } finally {
      _isLoading.value = false;
    }
  }

  // select a category
  void selectCategory(String categoryName) {
    if (categoryName == 'All') {
      _selectedCategory.value = null;
    } else {
      final category = _categories.firstWhereOrNull(
        (cat) => cat.name == categoryName || cat.displayName == categoryName,
      );
      _selectedCategory.value = category;
    }

    //Notify listeners that category selection changed
    update();
  }

  // Get category by name
  Category? getCategoryByName(String name) {
    return _categories.firstWhereOrNull(
      (cat) => cat.displayName == categoryNames || cat.name == categoryNames,
    );
  }

  // Fet category by ID
  Future<Category?> getCategoryById(String id) async {
    try {
      return await CategoryFirestoreService.getCategoryById(id);
    } catch (e) {
      print("Error getting category by ID: $e");
      return null;
    }
  }

  // Refresh categories
  Future<void> refreshCategories() async {
    await loadCategories();
  }

  //Get selected category name
  String get selectedCategoryName {
    return _selectedCategory.value?.name ?? 'All';
  }

  //Check if category is selected
  bool isCategorySelected(String categoryName) {
    if (categoryName == 'All') {
      return _selectedCategory.value == null;
    }
    return _selectedCategory.value?.displayName == categoryName ||
        _selectedCategory.value?.name == categoryName;
  }

  // get currently category name for diaplay
  String get selectedCategoryDisplayName {
    return _selectedCategory.value?.displayName ?? 'All';
  }

  // get categories with fallback
  List<String> getCategoriesWithFallback() {
    if (_categories.isNotEmpty) {
      return categoryNames;
    } else {
      // fallback categories if firestore is empty or loading
      return [
        'All',
        'เสื้อยืด',
        'กางเกงขาสั้น',
        'Clothing',
        'Accessories',
        'Sport',
      ];
    }
  }
}
