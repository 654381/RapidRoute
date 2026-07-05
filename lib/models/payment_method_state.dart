import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../services/firebase_service.dart';

/// A single saved payment method (card or UPI) for a user.
class SavedPaymentMethod {
  final String id; // Firestore document ID
  final String type; // 'card' | 'upi'

  // Card-specific fields
  final String cardLast4;
  final String cardHolder;
  final String cardExpiry;

  // UPI-specific field
  final String upiId;

  SavedPaymentMethod({
    required this.id,
    required this.type,
    this.cardLast4 = '',
    this.cardHolder = '',
    this.cardExpiry = '',
    this.upiId = '',
  });

  /// Human-readable one-line label for display in lists and chips.
  String get label {
    if (type == 'card') {
      return '•••• •••• •••• $cardLast4  ${cardHolder.isNotEmpty ? '· $cardHolder' : ''}';
    } else {
      return upiId;
    }
  }

  String get shortLabel {
    if (type == 'card') return '•••• $cardLast4';
    return upiId;
  }

  Map<String, dynamic> toFirestore() => {
        'type': type,
        'cardLast4': cardLast4,
        'cardHolder': cardHolder,
        'cardExpiry': cardExpiry,
        'upiId': upiId,
        'createdAt': FieldValue.serverTimestamp(),
      };

  factory SavedPaymentMethod.fromFirestore(Map<String, dynamic> d) =>
      SavedPaymentMethod(
        id: d['id'] as String? ?? '',
        type: d['type'] as String? ?? 'card',
        cardLast4: d['cardLast4'] as String? ?? '',
        cardHolder: d['cardHolder'] as String? ?? '',
        cardExpiry: d['cardExpiry'] as String? ?? '',
        upiId: d['upiId'] as String? ?? '',
      );
}

/// Global state for the current user's saved payment methods.
class PaymentMethodState extends ChangeNotifier {
  static final PaymentMethodState _instance = PaymentMethodState._internal();
  factory PaymentMethodState() => _instance;
  PaymentMethodState._internal();

  final List<SavedPaymentMethod> _methods = [];
  bool _isLoading = false;

  List<SavedPaymentMethod> get methods => List.unmodifiable(_methods);
  List<SavedPaymentMethod> get cards =>
      _methods.where((m) => m.type == 'card').toList();
  List<SavedPaymentMethod> get upis =>
      _methods.where((m) => m.type == 'upi').toList();
  bool get isLoading => _isLoading;

  void clear() {
    _methods.clear();
    notifyListeners();
  }

  Future<void> load() async {
    final uid = FirebaseService.currentUser?.uid;
    if (uid == null) return;
    _isLoading = true;
    notifyListeners();
    final data = await FirebaseService.getPaymentMethods(uid);
    _methods
      ..clear()
      ..addAll(data.map(SavedPaymentMethod.fromFirestore));
    _isLoading = false;
    notifyListeners();
  }

  /// Returns the new method on success, null on failure.
  Future<SavedPaymentMethod?> add({
    required String type,
    String cardLast4 = '',
    String cardHolder = '',
    String cardExpiry = '',
    String upiId = '',
  }) async {
    final uid = FirebaseService.currentUser?.uid;
    if (uid == null) return null;
    final method = SavedPaymentMethod(
      id: '',
      type: type,
      cardLast4: cardLast4,
      cardHolder: cardHolder,
      cardExpiry: cardExpiry,
      upiId: upiId,
    );
    final docId = await FirebaseService.addPaymentMethod(
        uid, method.toFirestore());
    final saved = SavedPaymentMethod(
      id: docId,
      type: type,
      cardLast4: cardLast4,
      cardHolder: cardHolder,
      cardExpiry: cardExpiry,
      upiId: upiId,
    );
    _methods.add(saved);
    notifyListeners();
    return saved;
  }

  Future<void> remove(String id) async {
    final uid = FirebaseService.currentUser?.uid;
    if (uid == null) return;
    _methods.removeWhere((m) => m.id == id);
    notifyListeners();
    await FirebaseService.deletePaymentMethod(uid, id);
  }
}

final paymentMethodState = PaymentMethodState();
