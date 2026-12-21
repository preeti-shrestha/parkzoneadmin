import 'package:parkzoneadmin/features/head-admin-dashboard/domain/repository/headadmin_dashboard_repo.dart';

class CheckAdminEmail {
  final HeadAdminDashboardRepo repository;

  CheckAdminEmail(this.repository);

  Future<bool> call(String email) {
    return repository.adminEmailExists(email);
  }
}