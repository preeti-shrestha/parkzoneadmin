import 'package:parkzoneadmin/features/auth/domain/entity/admin_entity.dart';
import 'package:parkzoneadmin/features/auth/domain/repository/auth_repository.dart';

class AdminLogin {
  final AuthRepository authRepository;
  AdminLogin(this.authRepository);
  Future<AdminEntity?> call(String adminEmail, String adminPassword) async{
    return await authRepository.adminLogin(adminEmail, adminPassword);
  }
}