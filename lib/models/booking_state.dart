import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../services/firebase_service.dart';

class AppBooking {
  final String providerName;
  final String serviceName;
  final String date;
  final String time;
  final String summary;
  final DateTime? bookingDateTime;

  AppBooking({
    required this.providerName,
    required this.serviceName,
    required this.date,
    required this.time,
    required this.summary,
    this.bookingDateTime,
  });

  /// True when the booked date+time is in the past.
  bool get isFinished {
    if (bookingDateTime == null) return false;
    return DateTime.now().isAfter(bookingDateTime!);
  }
}

/// Simple booking state management
class BookingState extends ChangeNotifier {
  static final BookingState _instance = BookingState._internal();
  factory BookingState() => _instance;
  BookingState._internal();

  final List<AppBooking> _bookings = [];
  bool _showBanner = false;

  List<AppBooking> get bookings => List.unmodifiable(_bookings);
  String? get lastBooking =>
      _bookings.isNotEmpty ? _bookings.first.summary : null;
  bool get showBanner => _showBanner;

  void clear() {
    _bookings.clear();
    _showBanner = false;
    notifyListeners();
  }

  void confirmBooking(
    String providerName,
    String serviceName,
    String date,
    String time, {
    DateTime? bookingDateTime,
  }) {
    final summary = '$serviceName with $providerName on $date at $time';
    _bookings.insert(
      0,
      AppBooking(
        providerName: providerName,
        serviceName: serviceName,
        date: date,
        time: time,
        summary: summary,
        bookingDateTime: bookingDateTime,
      ),
    );
    _showBanner = true;
    notifyListeners();

    // Auto-hide banner after 10 seconds
    Future.delayed(const Duration(seconds: 10), dismissBanner);

    // Persist to Firestore
    final uid = FirebaseService.currentUser?.uid;
    if (uid != null) {
      FirebaseService.saveBooking(uid, {
        'providerName': providerName,
        'serviceName': serviceName,
        'date': date,
        'time': time,
        'summary': summary,
        if (bookingDateTime != null)
          'bookingDateTime': Timestamp.fromDate(bookingDateTime),
        'createdAt': FieldValue.serverTimestamp(),
      });
    }
  }

  void dismissBanner() {
    _showBanner = false;
    notifyListeners();
  }

  Future<void> loadFromFirestore() async {
    final uid = FirebaseService.currentUser?.uid;
    if (uid == null) return;
    final data = await FirebaseService.getBookings(uid);
    _bookings.clear();
    for (final d in data) {
      DateTime? bookingDateTime;
      final ts = d['bookingDateTime'];
      if (ts is Timestamp) {
        bookingDateTime = ts.toDate();
      }
      _bookings.add(AppBooking(
        providerName: d['providerName'] ?? '',
        serviceName: d['serviceName'] ?? '',
        date: d['date'] ?? '',
        time: d['time'] ?? '',
        summary: d['summary'] ?? '',
        bookingDateTime: bookingDateTime,
      ));
    }
    notifyListeners();
  }
}

// Global booking instance
final bookingState = BookingState();
