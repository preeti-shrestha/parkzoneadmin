import 'package:parkzoneadmin/features/auth/domain/repository/auth_repository.dart';

class AdminLogout {
  final AuthRepository authRepository;
  AdminLogout(this.authRepository);
  Future<void> call(){
    return authRepository.signOut();
  }
}