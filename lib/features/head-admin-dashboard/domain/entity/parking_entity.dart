class ParkingEntity {
  String? parkingId;
  String? parkingAdminId;
  String? parkingLocationName;
  double? parkingLocationLatitude;
  double? parkingLocationLongitude;
  int? totalSlots;
  int? totalTwoWheelerSlots;
  int? totalFourWheelerSlots;
  bool? isActive;
  DateTime? createdAt;
  ParkingEntity({
    required this.parkingId,
    required this.parkingAdminId,
    required this.parkingLocationName,
    required this.parkingLocationLatitude,
    required this.parkingLocationLongitude,
    required this.totalSlots,
    required this.totalTwoWheelerSlots,
    required this.totalFourWheelerSlots,
    required this.isActive,
    required this.createdAt,
  });
}