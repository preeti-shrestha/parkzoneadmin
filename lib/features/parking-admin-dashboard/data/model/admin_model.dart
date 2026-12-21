import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/entity/admin_entity.dart';

class AdminModel extends AdminEntity {
  AdminModel({
    required super.adminId,
    required super.adminName,
    required super.adminEmail,
    required super.adminRole,
    required super.parkingId,
  });
  factory AdminModel.fromJson(Map<String, dynamic> json) => AdminModel(
    adminId: json['id'],
    adminName: json['name'],
    adminEmail: json['email'],
    adminRole: json['role'],
    parkingId: json['parkingId'],
  );
  Map<String, dynamic> toJson() => {
    'id': adminId,
    'name': adminName,
    'email': adminEmail,
    'role': adminRole,
    'parkingId': parkingId,
  };
}
