import 'package:parkzoneadmin/features/auth/domain/entity/admin_entity.dart';

class AdminModel extends AdminEntity {
  AdminModel({
    required super.adminId,
    required super.adminName,
    required super.adminEmail,
    required super.adminRole,
  });
  factory AdminModel.fromJson(Map<String, dynamic> json) => AdminModel(
    adminId: json['id'],
    adminName: json['name'],
    adminEmail: json['email'],
    adminRole: json['role'],
  );
  Map<String, dynamic> toJson() => {
    'id': adminId,
    'name': adminName,
    'email': adminEmail,
    'role': adminRole,
  };
}
