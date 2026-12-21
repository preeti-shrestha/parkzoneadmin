import 'package:parkzoneadmin/features/auth/domain/entity/admin_entity.dart';

abstract class AuthRepository{
  Future<AdminEntity?> adminLogin(String adminEmail,String adminPassword);
  Future<void> signOut();
  Future<AdminEntity?> getCurrentAdmin();
}