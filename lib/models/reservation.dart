// lib/models/reservation.dart
import 'package:cloud_firestore/cloud_firestore.dart';

class Reservation {
  final String id;
  final String userId;
  final String hotelId;
  final String hotelName;
  final DateTime startDate;
  final DateTime endDate;
  final int guests;
  final double totalPrice;
  final Timestamp createdAt;

  Reservation({
    required this.id,
    required this.userId,
    required this.hotelId,
    required this.hotelName,
    required this.startDate,
    required this.endDate,
    required this.guests,
    required this.totalPrice,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'hotelId': hotelId,
      'hotelName': hotelName,
      'startDate': Timestamp.fromDate(startDate),
      'endDate': Timestamp.fromDate(endDate),
      'guests': guests,
      'totalPrice': totalPrice,
      'createdAt': createdAt,
    };
  }

  factory Reservation.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    DateTime parseDate(dynamic v) {
      if (v == null) return DateTime.now();
      if (v is Timestamp) return v.toDate();
      if (v is String) return DateTime.parse(v);
      return DateTime.now();
    }

    final dynamic startVal = data['startDate'];
    final dynamic endVal = data['endDate'];
    final dynamic createdVal = data['createdAt'];

    return Reservation(
      id: doc.id,
      userId: data['userId'] ?? '',
      hotelId: data['hotelId'] ?? '',
      hotelName: data['hotelName'] ?? '',
      startDate: parseDate(startVal),
      endDate: parseDate(endVal),
      guests: (data['guests'] is int) ? data['guests'] as int : (data['guests'] is num ? (data['guests'] as num).toInt() : 1),
      totalPrice: (data['totalPrice'] is num) ? (data['totalPrice'] as num).toDouble() : 0.0,
      createdAt: (createdVal is Timestamp) ? createdVal : Timestamp.now(),
    );
  }
}
