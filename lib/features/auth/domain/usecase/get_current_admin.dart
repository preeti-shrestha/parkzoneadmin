import 'package:parkzoneadmin/features/auth/domain/entity/admin_entity.dart';
import 'package:parkzoneadmin/features/auth/domain/repository/auth_repository.dart';

class GetCurrentAdmin {
  final AuthRepository authRepositoryUseCase;
  GetCurrentAdmin(this.authRepositoryUseCase);
  Future<AdminEntity?> call(){
    return authRepositoryUseCase.getCurrentAdmin();
  }
}