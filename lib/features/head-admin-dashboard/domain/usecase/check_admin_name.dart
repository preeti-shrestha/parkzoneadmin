import 'package:parkzoneadmin/features/head-admin-dashboard/domain/repository/headadmin_dashboard_repo.dart';

class CheckAdminName {
  final HeadAdminDashboardRepo repository;

  CheckAdminName(this.repository);

  Future<bool> call(String name) {
    return repository.adminNameExists(name);
  }
}