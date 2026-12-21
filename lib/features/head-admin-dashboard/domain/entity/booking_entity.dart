class BookingEntity {
  String? bookingId;
  String? userId;
  String? parkingId;
  String? slotId;
  DateTime? bookedAt;
  DateTime? startTime;
  DateTime? endTime;
  String? bookingStatus;
  BookingEntity({
    required this.bookingId,
    required this.userId,
    required this.parkingId,
    required this.slotId,
    required this.bookedAt,
    required this.startTime,
    required this.endTime,
    required this.bookingStatus,
  });
}
