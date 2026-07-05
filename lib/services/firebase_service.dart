import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final FirebaseFirestore _db = FirebaseFirestore.instance;

  // ── Auth ─────────────────────────────────────────────────────────────────────
  static Future<UserCredential> signUp(String email, String password) =>
      _auth.createUserWithEmailAndPassword(email: email, password: password);

  static Future<UserCredential> signIn(String email, String password) =>
      _auth.signInWithEmailAndPassword(email: email, password: password);

  static Future<void> signOut() => _auth.signOut();

  static User? get currentUser => _auth.currentUser;

  static Stream<User?> get authStateChanges => _auth.authStateChanges();

  // ── User Profile ─────────────────────────────────────────────────────────────
  static Future<void> saveUserProfile(
      String uid, Map<String, dynamic> data) async {
    await _db.collection('users').doc(uid).set(data, SetOptions(merge: true));
  }

  static Future<Map<String, dynamic>?> getUserProfile(String uid) async {
    final doc = await _db.collection('users').doc(uid).get();
    return doc.data();
  }

  // ── Orders ───────────────────────────────────────────────────────────────────
  static Future<void> saveOrder(String uid, Map<String, dynamic> data) =>
      _db.collection('orders').doc(uid).collection('userOrders').add(data);

  static Future<List<Map<String, dynamic>>> getOrders(String uid) async {
    try {
      final snap = await _db
          .collection('orders')
          .doc(uid)
          .collection('userOrders')
          .orderBy('placedAt', descending: true)
          .get();
      return snap.docs
          .map((d) => {'firestoreId': d.id, ...d.data()})
          .toList();
    } catch (_) {
      return [];
    }
  }

  // ── Bookings ─────────────────────────────────────────────────────────────────
  static Future<void> saveBooking(String uid, Map<String, dynamic> data) =>
      _db.collection('bookings').doc(uid).collection('userBookings').add(data);

  static Future<List<Map<String, dynamic>>> getBookings(String uid) async {
    try {
      final snap = await _db
          .collection('bookings')
          .doc(uid)
          .collection('userBookings')
          .orderBy('createdAt', descending: true)
          .get();
      return snap.docs
          .map((d) => {'firestoreId': d.id, ...d.data()})
          .toList();
    } catch (_) {
      return [];
    }
  }

  // ── Payment Methods ───────────────────────────────────────────────────────────
  static Future<String> addPaymentMethod(
      String uid, Map<String, dynamic> data) async {
    final doc = await _db
        .collection('paymentMethods')
        .doc(uid)
        .collection('userPayments')
        .add(data);
    return doc.id;
  }

  static Future<List<Map<String, dynamic>>> getPaymentMethods(
      String uid) async {
    try {
      final snap = await _db
          .collection('paymentMethods')
          .doc(uid)
          .collection('userPayments')
          .orderBy('createdAt', descending: false)
          .get();
      return snap.docs
          .map((d) => {'id': d.id, ...d.data()})
          .toList();
    } catch (_) {
      return [];
    }
  }

  static Future<void> deletePaymentMethod(String uid, String docId) =>
      _db
          .collection('paymentMethods')
          .doc(uid)
          .collection('userPayments')
          .doc(docId)
          .delete();

  // ── Wishlist ──────────────────────────────────────────────────────────────────
  static Future<void> addToWishlist(
      String uid, Map<String, dynamic> data) async {
    await _db
        .collection('wishlist')
        .doc(uid)
        .collection('userWishlist')
        .doc(data['id'] as String)
        .set(data);
  }

  static Future<List<Map<String, dynamic>>> getWishlist(String uid) async {
    try {
      final snap = await _db
          .collection('wishlist')
          .doc(uid)
          .collection('userWishlist')
          .get();
      return snap.docs.map((d) => d.data()).toList();
    } catch (_) {
      return [];
    }
  }

  static Future<void> removeFromWishlist(String uid, String productId) =>
      _db
          .collection('wishlist')
          .doc(uid)
          .collection('userWishlist')
          .doc(productId)
          .delete();
}
