import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../services/firebase_service.dart';
import 'order_state.dart';
import 'booking_state.dart';
import 'payment_method_state.dart';
import 'wishlist_state.dart';

class UserState extends ChangeNotifier {
  static final UserState _instance = UserState._internal();
  factory UserState() => _instance;
  UserState._internal() {
    FirebaseService.authStateChanges.listen(_onAuthChanged);
  }

  String _userName = '';
  String _phoneNumber = '';
  String _address = '';
  String _email = '';

  // Saved payment method (card/upi/cod)
  String _savedPaymentType = '';
  String _savedCardLast4 = '';
  String _savedCardHolder = '';
  String _savedCardExpiry = '';
  String _savedUpiId = '';

  String get userName => _userName;
  String get phoneNumber => _phoneNumber;
  String get address => _address;
  String get email => _email;
  String get savedPaymentType => _savedPaymentType;
  String get savedCardLast4 => _savedCardLast4;
  String get savedCardHolder => _savedCardHolder;
  String get savedCardExpiry => _savedCardExpiry;
  String get savedUpiId => _savedUpiId;
  /// Display name — falls back to the email's local part so we never show "Guest"
  String get displayName {
    if (_userName.isNotEmpty) return _userName;
    if (_email.isNotEmpty) return _email.split('@').first;
    return 'Guest';
  }
  bool get isLoggedIn => FirebaseService.currentUser != null;

  // Eagerly set email from Firebase Auth so screens never show "Guest"
  // while the Firestore profile is still loading.
  void _onAuthChanged(User? user) async {
    if (user == null) {
      _userName = '';
      _phoneNumber = '';
      _address = '';
      _email = '';
      // Clear user-specific data on logout
      orderState.clear();
      bookingState.clear();
      paymentMethodState.clear();
      wishlistState.clear();
      notifyListeners();
    } else {
      // Immediately surface the email so the UI shows something real
      if (_email.isEmpty) {
        _email = user.email ?? '';
        notifyListeners();
      }
      await _loadProfile(user.uid);
      // If Firestore had no profile doc, keep email from Auth as fallback
      if (_email.isEmpty) _email = user.email ?? '';
      notifyListeners();
      // Load user-specific orders and bookings
      orderState.loadFromFirestore();
      bookingState.loadFromFirestore();
      paymentMethodState.load();
      wishlistState.load();
    }
  }

  Future<void> _loadProfile(String uid) async {
    final data = await FirebaseService.getUserProfile(uid);
    if (data != null) {
      _userName = data['name'] ?? '';
      _phoneNumber = data['phone'] ?? '';
      _address = data['address'] ?? '';
      _email = data['email'] ?? '';
      final payment = data['paymentInfo'] as Map<String, dynamic>?;
      if (payment != null) {
        _savedPaymentType = payment['type'] ?? '';
        _savedCardLast4 = payment['cardLast4'] ?? '';
        _savedCardHolder = payment['cardHolder'] ?? '';
        _savedCardExpiry = payment['cardExpiry'] ?? '';
        _savedUpiId = payment['upiId'] ?? '';
      }
    }
  }

  /// Returns null on success, error string on failure.
  Future<String?> signUp({
    required String name,
    required String phone,
    required String email,
    required String address,
    required String password,
  }) async {
    try {
      final cred = await FirebaseService.signUp(email, password);
      final uid = cred.user!.uid;
      await FirebaseService.saveUserProfile(uid, {
        'name': name,
        'phone': phone,
        'email': email,
        'address': address,
      });
      _userName = name;
      _phoneNumber = phone;
      _address = address;
      _email = email;
      notifyListeners();
      return null;
    } on FirebaseAuthException catch (e) {
      return _authError(e.code);
    } catch (_) {
      return 'Something went wrong. Please try again.';
    }
  }

  /// Returns null on success, error string on failure.
  Future<String?> signIn(String email, String password) async {
    try {
      final cred = await FirebaseService.signIn(email, password);
      final uid = cred.user?.uid;
      if (uid != null) {
        await _loadProfile(uid);
        notifyListeners();
      }
      return null;
    } on FirebaseAuthException catch (e) {
      return _authError(e.code);
    } catch (_) {
      return 'Something went wrong. Please try again.';
    }
  }

  Future<void> logout() async {
    await FirebaseService.signOut();
  }

  /// Called from screens that may have missed the async notification.
  Future<void> ensureProfileLoaded() async {
    final user = FirebaseService.currentUser;
    if (user == null) return;
    // Always set email from Auth in case _onAuthChanged hasn't fired yet
    if (_email.isEmpty) {
      _email = user.email ?? '';
      notifyListeners();
    }
    // Load Firestore profile if name is still unknown
    if (_userName.isEmpty) {
      await _loadProfile(user.uid);
      if (_email.isEmpty) _email = user.email ?? '';
      notifyListeners();
    }
  }

  Future<void> updateProfile({
    String? name,
    String? phone,
    String? address,
    String? email,
  }) async {
    if (name != null) _userName = name;
    if (phone != null) _phoneNumber = phone;
    if (address != null) _address = address;
    if (email != null) _email = email;
    notifyListeners();
    final uid = FirebaseService.currentUser?.uid;
    if (uid != null) {
      await FirebaseService.saveUserProfile(uid, {
        if (name != null) 'name': name,
        if (phone != null) 'phone': phone,
        if (address != null) 'address': address,
        if (email != null) 'email': email,
      });
    }
  }

  /// Saves the user's preferred payment method (card last4/UPI, no CVV stored).
  Future<void> updateSavedPayment({
    required String type,
    String cardLast4 = '',
    String cardHolder = '',
    String cardExpiry = '',
    String upiId = '',
  }) async {
    _savedPaymentType = type;
    _savedCardLast4 = cardLast4;
    _savedCardHolder = cardHolder;
    _savedCardExpiry = cardExpiry;
    _savedUpiId = upiId;
    notifyListeners();
    final uid = FirebaseService.currentUser?.uid;
    if (uid != null) {
      await FirebaseService.saveUserProfile(uid, {
        'paymentInfo': {
          'type': type,
          'cardLast4': cardLast4,
          'cardHolder': cardHolder,
          'cardExpiry': cardExpiry,
          'upiId': upiId,
        },
      });
    }
  }

  String _authError(String code) {
    switch (code) {
      case 'email-already-in-use':
        return 'This email is already registered.';
      case 'invalid-email':
        return 'Invalid email address.';
      case 'weak-password':
        return 'Password must be at least 6 characters.';
      case 'user-not-found':
        return 'No account found with this email.';
      case 'wrong-password':
        return 'Incorrect password.';
      case 'invalid-credential':
        return 'Incorrect email or password.';
      case 'too-many-requests':
        return 'Too many attempts. Try again later.';
      default:
        return 'Something went wrong. Please try again.';
    }
  }
}

// Global user instance
final userState = UserState();
