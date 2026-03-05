import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:myappshirts/models/product.dart';

class ProductFirestoreService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static const String _productsCollection = 'products';

  // Get all products
  static Future<List<Map<String, dynamic>>> getAllProducts(
    dynamic querySnapshot,
  ) async {
    try {
      final QuerySnapshot = await _firestore
          .collection(_productsCollection)
          .where('isActive', isEqualTo: true)
          .orderBy('createdAt', descending: true)
          .get();

      return querySnapshot.docs.map((doc) {
        return Product.fromfirestore(doc.data(), doc.id);
      }).toList();
    } catch (e) {
      print('Error fetching products: $e');
      return [];
    }
  }

  // Get product by category
  static Future<List<Product>> getProductsByCategory(String category) async {
    try {
      final QuerySnapshot = await _firestore
          .collection(_productsCollection)
          .where('isActive', isEqualTo: true)
          .where('category', isEqualTo: category)
          .orderBy('createdAt', descending: true)
          .get();

      return QuerySnapshot.docs.map((doc) {
        return Product.fromfirestore(doc.data(), doc.id);
      }).toList();
    } catch (e) {
      print('Error fetching products by category: $e');
      return [];
    }
  }

  // Get featured products
  static Future<List<Product>> getFeaturedProducts() async {
    try {
      final QuerySnapshot = await _firestore
          .collection(_productsCollection)
          .where('isActive', isEqualTo: true)
          .where('isFeatured', isEqualTo: true)
          .orderBy('createdAt', descending: true)
          .limit(10)
          .get();

      return QuerySnapshot.docs.map((doc) {
        return Product.fromfirestore(doc.data(), doc.id);
      }).toList();
    } catch (e) {
      print('Error fetching featured products : $e');
      return [];
    }
  }

  // Get featured on sale
  static Future<List<Product>> getSaleProducts() async {
    try {
      final QuerySnapshot = await _firestore
          .collection(_productsCollection)
          .where('isActive', isEqualTo: true)
          .where('isOnSale', isEqualTo: true)
          .orderBy('createdAt', descending: true)
          .get();

      return QuerySnapshot.docs.map((doc) {
        return Product.fromfirestore(doc.data(), doc.id);
      }).toList();
    } catch (e) {
      print('Error fetching sale products : $e');
      return [];
    }
  }

  // Search products
  static Future<List<Product>> searchProducts(String searchTrem) async {
    try {
      final QuerySnapshot = await _firestore
          .collection(_productsCollection)
          .where('isActive', isEqualTo: true)
          .where('srarchKeywords', arrayContains: searchTrem.toLowerCase())
          .get();

      return QuerySnapshot.docs.map((doc) {
        return Product.fromfirestore(doc.data(), doc.id);
      }).toList();
    } catch (e) {
      print('Error searching products : $e');
      return [];
    }
  }

  // Get product by ID
  static Future<Product?> getProductById(String productId) async {
    try {
      final doc = await _firestore
          .collection(_productsCollection)
          .doc(productId)
          .get();

      if (doc.exists) {
        return Product.fromfirestore(doc.data()!, doc.id);
      }
      return null;
    } catch (e) {
      print('Error fetching products by ID: $e');
      return null;
    }
  }

  // Get product stream for real-time updates
  static Stream<List<Product>> getProductStream() {
    return _firestore
        .collection(_productsCollection)
        .where('isActive', isEqualTo: true)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) {
            return Product.fromfirestore(doc.data(), doc.id);
          }).toList();
        });
  }

  // Get product by price range
  static Future<List<Product>> getProductsByPriceRange({
    required double minPrice,
    required double maxPrice,
  }) async {
    try {
      final QuerySnapshot = await _firestore
          .collection(_productsCollection)
          .where('isActive', isEqualTo: true)
          .where('price', isGreaterThanOrEqualTo: minPrice)
          .where('price', isLessThanOrEqualTo: maxPrice)
          .orderBy('price', descending: false)
          .get();

      return QuerySnapshot.docs.map((doc) {
        return Product.fromfirestore(doc.data(), doc.id);
      }).toList();
    } catch (e) {
      print('Error fetching products by price range : $e');
      return [];
    }
  }

  // Get all categories
  static Future<List<String>> getAllCategories() async {
    try {
      final QuerySnapshot = await _firestore
          .collection(_productsCollection)
          .where('isActive', isEqualTo: true)
          .get();

      final categories = <String>{};

      for (var doc in QuerySnapshot.docs) {
        final data = doc.data();
        if (data['category'] != null) {
          categories.add(data['category'] as String);
        }
      }

      return categories.toList()..sort();
    } catch (e) {
      print('Error fetching categories : $e');
      return [];
    }
  }
}
