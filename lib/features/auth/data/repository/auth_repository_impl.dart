import 'package:parkzoneadmin/features/auth/data/source/admin_source.dart';
import 'package:parkzoneadmin/features/auth/domain/repository/auth_repository.dart';

import '../../domain/entity/admin_entity.dart';

class AuthRepositoryImpl implements AuthRepository{
  AuthSource api;
  AuthRepositoryImpl(this.api);
  @override
  Future<AdminEntity?> adminLogin(String adminEmail, String adminPassword) async {
    return await api.adminLogin(adminEmail, adminPassword);
  }
  @override
  Future<void> signOut(){
    return api.signOut();
  }

  @override
  Future<AdminEntity?> getCurrentAdmin() {
    return api.getCurrentAdmin();
  }
}