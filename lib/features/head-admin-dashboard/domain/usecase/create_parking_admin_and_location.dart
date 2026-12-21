import 'package:parkzoneadmin/features/head-admin-dashboard/domain/entity/admin_entity.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/entity/parking_entity.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/repository/headadmin_dashboard_repo.dart';

class CreateParkingAdminAndLocation {
  final HeadAdminDashboardRepo repository;
  CreateParkingAdminAndLocation(this.repository);
  Future<void> call({
    required AdminEntity admin,
    required ParkingEntity parking,
    required String password,
  }) async {
    await repository.createParkingAdminAndLocation(
      admin: admin,
      parking: parking,
      password: password,
    );
  }
}
