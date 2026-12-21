import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/entity/user_entity.dart';

class UserModel extends UserEntity {
  UserModel({
    required super.userId,
    required super.userName,
    required super.userEmail,
    required super.verificationStatus,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    userId: json['userId'],
    userName: json['userName'],
    userEmail: json['userEmail'],
    verificationStatus: json['verificationStatus'],
  );

  Map<String, dynamic> toJson() => {
    'userId': userId,
    'userName': userName,
    'userEmail': userEmail,
    'verificationStatus': verificationStatus,
  };
}