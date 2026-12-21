import 'package:parkzoneadmin/features/head-admin-dashboard/domain/repository/headadmin_dashboard_repo.dart';

class CheckLocationName {
  final HeadAdminDashboardRepo repository;

  CheckLocationName(this.repository);

  Future<bool> call(String locationName) {
    return repository.parkingLocationNameExists(locationName);
  }
}