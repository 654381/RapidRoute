import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/firebase_service.dart';

class WishlistState extends ChangeNotifier {
  static final WishlistState _instance = WishlistState._internal();
  factory WishlistState() => _instance;
  WishlistState._internal();

  final List<Product> _items = [];

  List<Product> get items => List.unmodifiable(_items);
  int get count => _items.length;
  bool contains(String productId) => _items.any((p) => p.id == productId);

  Future<void> load() async {
    final uid = FirebaseService.currentUser?.uid;
    if (uid == null) return;
    final data = await FirebaseService.getWishlist(uid);
    _items.clear();
    for (final d in data) {
      final product = _productFromMap(d);
      if (product != null) _items.add(product);
    }
    notifyListeners();
  }

  Future<void> toggle(Product product) async {
    final uid = FirebaseService.currentUser?.uid;
    if (uid == null) return;
    if (contains(product.id)) {
      _items.removeWhere((p) => p.id == product.id);
      notifyListeners();
      await FirebaseService.removeFromWishlist(uid, product.id);
    } else {
      _items.add(product);
      notifyListeners();
      await FirebaseService.addToWishlist(uid, _productToMap(product));
    }
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }

  Map<String, dynamic> _productToMap(Product p) => {
        'id': p.id,
        'name': p.name,
        'description': p.description,
        'price': p.price,
        'originalPrice': p.originalPrice,
        'image': p.image,
        'categoryId': p.categoryId,
        'unit': p.unit,
        'rating': p.rating,
        'reviewCount': p.reviewCount,
      };

  Product? _productFromMap(Map<String, dynamic> d) {
    try {
      return Product(
        id: d['id'] as String,
        name: d['name'] as String,
        description: d['description'] as String? ?? '',
        price: (d['price'] as num).toDouble(),
        originalPrice: d['originalPrice'] != null
            ? (d['originalPrice'] as num).toDouble()
            : null,
        image: d['image'] as String,
        categoryId: d['categoryId'] as String,
        unit: d['unit'] as String? ?? '',
        rating: (d['rating'] as num?)?.toDouble() ?? 4.5,
        reviewCount: (d['reviewCount'] as num?)?.toInt() ?? 0,
      );
    } catch (_) {
      return null;
    }
  }
}

final wishlistState = WishlistState();
