import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/entity/slot_entity.dart';

class SlotModel extends SlotEntity {
  SlotModel({
    required super.slotId,
    required super.parkingId,
    required super.vehicleType,
    required super.slotNumber,
    required super.isActive,
  });

  factory SlotModel.fromJson(Map<String,dynamic> json)=>SlotModel(
      slotId: json['slotId'],
      parkingId: json['parkingId'],
      vehicleType: json['vehicleType'],
      slotNumber: json['slotNumber'],
      isActive: json['isActive']
  );

  Map<String,dynamic> toJson()=>{
    'slotId':slotId,
    'parkingId':parkingId,
    'vehicleType':vehicleType,
    'slotNumber':slotNumber,
    'isActive':isActive
  };
}
