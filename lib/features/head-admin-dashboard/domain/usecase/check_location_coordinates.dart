import 'package:parkzoneadmin/features/head-admin-dashboard/domain/repository/headadmin_dashboard_repo.dart';

class CheckLocationCoordinates {
  final HeadAdminDashboardRepo repository;

  CheckLocationCoordinates(this.repository);

  Future<bool> call(
      double latitude,
      double longitude,
      ) {
    return repository.parkingLocationCoordinatesExist(
      latitude,
      longitude,
    );
  }
}