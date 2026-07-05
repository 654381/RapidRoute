import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'cart_state.dart';
import 'product.dart';
import '../services/firebase_service.dart';
import '../l10n/app_l10n.dart';

enum OrderStatus { confirmed, packed, shipped, outForDelivery, delivered }

extension OrderStatusLabel on OrderStatus {
  String get label {
    switch (this) {
      case OrderStatus.confirmed:
        return AppL10n.current.statusConfirmed;
      case OrderStatus.packed:
        return AppL10n.current.statusPacked;
      case OrderStatus.shipped:
        return AppL10n.current.statusShipped;
      case OrderStatus.outForDelivery:
        return AppL10n.current.statusOutForDelivery;
      case OrderStatus.delivered:
        return AppL10n.current.statusDelivered;
    }
  }

  String get description {
    switch (this) {
      case OrderStatus.confirmed:
        return AppL10n.current.statusConfirmedDesc;
      case OrderStatus.packed:
        return AppL10n.current.statusPackedDesc;
      case OrderStatus.shipped:
        return AppL10n.current.statusShippedDesc;
      case OrderStatus.outForDelivery:
        return AppL10n.current.statusOutForDeliveryDesc;
      case OrderStatus.delivered:
        return AppL10n.current.statusDeliveredDesc;
    }
  }

  IconData get icon {
    switch (this) {
      case OrderStatus.confirmed:
        return Icons.check_circle_outline;
      case OrderStatus.packed:
        return Icons.inventory_2_outlined;
      case OrderStatus.shipped:
        return Icons.local_shipping_outlined;
      case OrderStatus.outForDelivery:
        return Icons.delivery_dining_outlined;
      case OrderStatus.delivered:
        return Icons.home_outlined;
    }
  }
}

class AppOrder {
  final String id;
  final List<CartItem> items;
  final double total;
  final String address;
  final String paymentMethod;
  final DateTime placedAt;
  final OrderStatus currentStatus;

  AppOrder({
    required this.id,
    required this.items,
    required this.total,
    required this.address,
    required this.paymentMethod,
    required this.placedAt,
    this.currentStatus = OrderStatus.confirmed,
  });

  AppOrder copyWith({OrderStatus? status}) {
    return AppOrder(
      id: id,
      items: items,
      total: total,
      address: address,
      paymentMethod: paymentMethod,
      placedAt: placedAt,
      currentStatus: status ?? currentStatus,
    );
  }
}

class OrderState extends ChangeNotifier {
  static final OrderState _instance = OrderState._internal();
  factory OrderState() => _instance;
  OrderState._internal();

  final List<AppOrder> _orders = [];

  List<AppOrder> get orders => List.unmodifiable(_orders);

  void clear() {
    _orders.clear();
    notifyListeners();
  }

  String addOrder({
    required List<CartItem> items,
    required double total,
    required String address,
    required String paymentMethod,
  }) {
    final id = 'RR${DateTime.now().millisecondsSinceEpoch % 1000000}';
    _orders.insert(
      0,
      AppOrder(
        id: id,
        items: List.from(items),
        total: total,
        address: address,
        paymentMethod: paymentMethod,
        placedAt: DateTime.now(),
      ),
    );
    notifyListeners();

    // Persist to Firestore
    final uid = FirebaseService.currentUser?.uid;
    if (uid != null) {
      FirebaseService.saveOrder(uid, {
        'id': id,
        'items': items
            .map((i) => {
                  'productId': i.product.id,
                  'name': i.product.name,
                  'price': i.product.price,
                  'quantity': i.quantity,
                  'image': i.product.image,
                  'unit': i.product.unit,
                })
            .toList(),
        'total': total,
        'address': address,
        'paymentMethod': paymentMethod,
        'placedAt': FieldValue.serverTimestamp(),
        'status': 'confirmed',
      });
    }

    return id;
  }

  Future<void> loadFromFirestore() async {
    final uid = FirebaseService.currentUser?.uid;
    if (uid == null) return;
    final data = await FirebaseService.getOrders(uid);
    _orders.clear();
    for (final d in data) {
      final rawItems = d['items'] as List<dynamic>? ?? [];
      final cartItems = rawItems.map((i) {
        final p = Product(
          id: i['productId'] ?? '',
          name: i['name'] ?? '',
          description: '',
          price: (i['price'] as num? ?? 0).toDouble(),
          image: i['image'] ?? '',
          categoryId: '',
          unit: i['unit'] ?? '',
        );
        return CartItem(
            product: p, quantity: (i['quantity'] as num? ?? 1).toInt());
      }).toList();
      _orders.add(AppOrder(
        id: d['id'] ?? '',
        items: cartItems,
        total: (d['total'] as num? ?? 0).toDouble(),
        address: d['address'] ?? '',
        paymentMethod: d['paymentMethod'] ?? '',
        placedAt: (d['placedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
        currentStatus: _parseStatus(d['status'] as String?),
      ));
    }
    notifyListeners();
  }

  static OrderStatus _parseStatus(String? s) {
    switch (s) {
      case 'packed':
        return OrderStatus.packed;
      case 'shipped':
        return OrderStatus.shipped;
      case 'outForDelivery':
        return OrderStatus.outForDelivery;
      case 'delivered':
        return OrderStatus.delivered;
      default:
        return OrderStatus.confirmed;
    }
  }
}

// Global order instance
final orderState = OrderState();
