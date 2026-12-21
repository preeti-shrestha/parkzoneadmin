import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/entity/booking_entity.dart';

class BookingModel extends BookingEntity {
  BookingModel({
    required super.bookingId,
    required super.userId,
    required super.parkingId,
    required super.slotId,
    required super.bookedAt,
    required super.startTime,
    required super.endTime,
    required super.bookingStatus,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) => BookingModel(
    bookingId: json['bookingId'],
    userId: json['userId'],
    parkingId: json['parkingId'],
    slotId: json['slotId'],
    bookedAt: (json['bookedAt'] as Timestamp).toDate(),
    startTime: (json['startTime'] as Timestamp).toDate(),
    endTime: (json['endTime'] as Timestamp).toDate(),
    bookingStatus: json['bookingStatus'],
  );

  Map<String, dynamic> toJson() => {
    'bookingId': bookingId,
    'userId': userId,
    'parkingId': parkingId,
    'slotId': slotId,
    'bookedAt': bookedAt,
    'startTime': startTime,
    'endTime': endTime,
    'bookingStatus': bookingStatus,
  };
}
