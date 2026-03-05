import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreDataSeeder {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Seed all data
  static Future<void> seedAllData() async {
    await _seedProducts();
    await seedCategory();
  }

  // Add sample categories to Firestore
  static Future<void> seedCategory() async {
    final sampleCategories = [
      {
        'name': 'เสื้อยืด',
        'description': 'Clothing and apparel items',
        'isActive': true,
        'sortOrder': 1,
        'subcategores': [
          'Smartphones',
          'เสื้อยืด',
          'Tablets',
          'Wearables',
          'Audio',
        ],
        'matadata': {'color': '#2196F3', 'icon': 'electronics'},
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
      {
        'name': 'accessories',
        'description': 'Fashion accessories',
        'isActive': true,
        'sortOrder': 1,
        'subcategores': [
          'Smartphones',
          'Laptops',
          'Tablets',
          'Wearables',
          'Audio',
        ],
        'matadata': {'color': '#2196F3', 'icon': 'electronics'},
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
      {
        'name': 'footwear',
        'description': 'Shoes and footwear',
        'isActive': true,
        'sortOrder': 1,
        'subcategores': [
          'Smartphones',
          'Laptops',
          'Tablets',
          'Wearables',
          'Audio',
        ],
        'matadata': {'color': '#2196F3', 'icon': 'electronics'},
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
      {
        'name': 'clothing',
        'description': 'Fashionn and apparel for men and women',
        'isActive': true,
        'sortOrder': 1,
        'subcategores': [
          'Smartphones',
          'Laptops',
          'Tablets',
          'Wearables',
          'Audio',
        ],
        'matadata': {'color': '#2196F3', 'icon': 'electronics'},
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
      {
        'name': 'Sports',
        'description': 'Sports and equipment and fitness gear',
        'isActive': true,
        'sortOrder': 1,
        'subcategores': [
          'Smartphones',
          'Laptops',
          'Tablets',
          'Wearables',
          'Audio',
        ],
        'matadata': {'color': '#2196F3', 'icon': 'electronics'},
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
    ];

    try {
      // Check if categories already exist
      final existingCategories = await _firestore
          .collection('categories')
          .limit(1)
          .get();

      if (existingCategories.docs.isEmpty) {
        for (var category in sampleCategories) {
          await _firestore.collection('categories').add(category);
        }
        print('Sample categories added to Firestore successfully!.');
      } else {
        print('Categories already exist in Firestore. Skipping seeding data.');
      }
    } catch (e) {
      print('Error seeding categories: $e');
    }
  }

  // Add sample products to Firestore
  static Future<void> _seedProducts() async {
    final sampleProducts = [
      {
        'name': 'Air jordan 1 Retro',
        'description': 'Classic basketball shoes with iconic desing. ',
        'category': 'Footwear',
        'price': 170.99,
        'oldPrice': 29.99,
        'currency': 'THB',
        'images': ['assets/images/shoe.jpg'],
        'primaryImage': 'assets/images/shoe.jpg',
        'brand': 'Nike',
        'stock': 100,
        'isActive': true,
        'isFeatured': true,
        'isOnSale': false,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
      // Add more sample products as needed
    ];
    try {
      // Check if products already exist
      final existingProducts = await _firestore
          .collection('products')
          .limit(1)
          .get();

      if (existingProducts.docs.isEmpty) {
        for (var product in sampleProducts) {
          await _firestore.collection('products').add(product);
        }
        print('Sample products added to Firestore successfully!.');
      } else {
        print('Products already exist in Firestore. Skipping seeding data.');
      }
    } catch (e) {
      print('Error seeding products: $e');
    }
  }

  static Future<void> seedSampleData() async {}
}
