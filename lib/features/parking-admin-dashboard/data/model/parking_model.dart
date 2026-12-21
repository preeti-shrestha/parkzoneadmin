import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/entity/parking_entity.dart';

class ParkingModel extends ParkingEntity {
  ParkingModel({
    required super.parkingId,
    required super.parkingAdminId,
    required super.parkingLocationName,
    required super.parkingLocationLatitude,
    required super.parkingLocationLongitude,
    required super.totalSlots,
    required super.totalTwoWheelerSlots,
    required super.totalFourWheelerSlots,
    required super.isActive,
    required super.createdAt,
  });

  factory ParkingModel.fromJson(Map<String, dynamic> json) => ParkingModel(
    parkingId: json['parkingId'],
    parkingAdminId: json['parkingAdminId'],
    parkingLocationName: json['parkingLocationName'],
    parkingLocationLatitude: json['parkingLocationLatitude'],
    parkingLocationLongitude: json['parkingLocationLongitude'],
    totalSlots: json['totalSlots'],
    totalTwoWheelerSlots: json['totalTwoWheelerSlots'],
    totalFourWheelerSlots: json['totalFourWheelerSlots'],
    isActive: json['isActive'],
    createdAt: DateTime.parse(json['createdAt']),
  );

  Map<String, dynamic> toJson() => {
    'parkingId': parkingId,
    'parkingAdminId': parkingAdminId,
    'parkingLocationName': parkingLocationName,
    'parkingLocationLatitude': parkingLocationLatitude,
    'parkingLocationLongitude': parkingLocationLongitude,
    'totalSlots': totalSlots,
    'totalTwoWheelerSlots': totalTwoWheelerSlots,
    'totalFourWheelerSlots': totalFourWheelerSlots,
    'isActive': isActive,
    'createdAt': createdAt.toString(),
  };
}
