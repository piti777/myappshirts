import 'package:cloud_firestore/cloud_firestore.dart';

class Product {
  final String id;
  final String name;
  final String category;
  final String? subCategory;
  final double price;
  final double? oldPrice;
  final String? currency;
  final String description;
  final List<String> images;
  final String primaryImage;
  final String? brand;
  final String? sku;
  final int stock;
  final bool isActive;
  final bool isfeatured;
  final bool isOnSale;
  final double rating;
  final int reviewCount;
  final List<String> tags;
  final Map<String, dynamic> specifications;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Product({
    required this.id,
    required this.name,
    required this.category,
    this.subCategory,
    required this.price,
    this.oldPrice,
    this.currency = 'THB',
    required this.images,
    required this.primaryImage,
    required this.description,
    this.brand,
    this.sku,
    this.stock = 0,
    this.isActive = true,
    this.isfeatured = false,
    this.isOnSale = false,
    this.rating = 0.0,
    this.reviewCount = 0,
    this.tags = const [],
    this.specifications = const {},
    this.createdAt,
    this.updatedAt,
  });

  // Create product from Firebase document
  factory Product.fromfirestore(Map<String, dynamic> data, String id) {
    return Product(
      id: id,
      name: data['name'] ?? '',
      category: data['category'] ?? '',
      subCategory: data['subCategory'],
      price: (data['price'] ?? 0.0).toDouble(),
      oldPrice: data['oldPrice']?.toDouble(),
      currency: data['currency'] ?? 'THB',
      images: List<String>.from(data['images'] ?? data['images']?[0] ?? ''),
      primaryImage: data['primaryImage'] ?? '',
      description: data['description'] ?? '',
      brand: data['brand'],
      sku: data['sku'],
      stock: data['stock'] ?? 0,
      isActive: data['isActive'] ?? true,
      isfeatured: data['isfeatured'] ?? false,
      isOnSale: data['isOnSale'] ?? false,
      rating: (data['rating'] ?? 0.0).toDouble(),
      reviewCount: data['reviewCount'] ?? 0,
      tags: List<String>.from(data['tags'] ?? []),
      specifications: Map<String, dynamic>.from(data['specifications'] ?? {}),
      createdAt: data['createdAt']?.toDate(),
      updatedAt: data['updatedAt']?.toDate(),
    );
  }

  // Convert product to map for Firebase document
  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'category': category,
      'subCategory': subCategory,
      'price': price,
      'oldPrice': oldPrice,
      'currency': currency,
      'images': images,
      'primaryImage': primaryImage,
      'description': description,
      'brand': brand,
      'sku': sku,
      'stock': stock,
      'isActive': isActive,
      'isfeatured': isfeatured,
      'isOnSale': isOnSale,
      'rating': rating,
      'reviewCount': reviewCount,
      'tags': tags,
      'specifications': specifications,
      'createdAt': createdAt,
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }

  // Backward compatibility getter for imageURL
  String get imageURL => primaryImage;

  // check if product has discount
  bool get hasDiscount => oldPrice != null && oldPrice! > price;

  // Calculate discount percentage
  int get discountPercentage {
    if (!hasDiscount) return 0;
    return (((oldPrice! - price) / oldPrice!) * 100).round();
  }

  // Check if product is in stock
  bool get isInStock => stock > 0;

  //Get formatted price
  String? get formattedPrice =>
      oldPrice != null ? '\$${oldPrice!.toStringAsFixed(2)}' : null;

  // Delete product from Firestore
  static Future<bool> deleteProduct(String productId) async {
    try {
      await FirebaseFirestore.instance
          .collection('products')
          .doc(productId)
          .delete();
      return true;
    } catch (e) {
      print('Error deleting product: $e');
      rethrow;
    }
  }
}

// Legacy dummy data for backward compatibility
final List<Product> products = [
  const Product(
    id: 'dummy1',
    name: 'กางเกงขาสั้น',
    category: 'กางเกงขาสั้น',
    price: 69.00,
    oldPrice: 189.00,
    stock: 10,
    images: ['assets/images/กางเกง2.jpeg'],
    primaryImage: 'assets/images/กางเกง2.jpeg',
    description: 'this is a description of the product 1',
  ),
  const Product(
    id: 'dummy2',
    name: 'เสื้อยืดวินเทจ',
    category: 'เสื้อยืด',
    price: 88.00,
    oldPrice: 150.00,
    stock: 15,
    images: ['assets/images/images (1).jpeg'],
    primaryImage: 'assets/images/images (1).jpeg',
    description:
        'เสื้อ วงnirvana ปี 1991 ตำแหน่งอกตรงกลางมีรูปนางฟ้า สภาพดีมากๆ มีตำหนินิดหน่อยตรงแขนขวา',
  ),
  const Product(
    id: 'dummy3',
    name: 'h&m',
    category: 'เสื้อยืด',
    price: 129.00,
    stock: 8,
    images: ['assets/images/h&m.jpg'],
    primaryImage: 'assets/images/h&m.jpg',
    description: 'this is a description of the product 3',
  ),
  // const Product(
  //   id: 'dummy4',
  //   name: 'Puma shoes',
  //   category: 'footwear',
  //   price: 99.00,
  //   stock: 12,
  //   images: ['assets/images/shoes2.jpg'],
  //   primaryImage: 'assets/images/shoes2.jpg',
  //   description: 'this is a description of the product 4',
  // ),
  const Product(
    id: 'dummy5',
    name: 'Champion',
    category: 'เสื้อยืด',
    price: 88.00,
    oldPrice: 150.00,
    stock: 20,
    images: ['assets/images/images (2).jpeg'],
    primaryImage: 'assets/images/images (2).jpeg',
    description: 'this is a description of the product 2',
  ),
];
