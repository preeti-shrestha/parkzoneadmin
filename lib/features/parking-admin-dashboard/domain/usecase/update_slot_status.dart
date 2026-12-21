import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/repository/parkingadmin_dashboard_repo.dart';

class UpdateSlotStatus {
  final ParkingAdminDashboardRepo repo;

  UpdateSlotStatus(this.repo);

  Future<void> call(
      String slotId,
      bool isActive,
      ) {
    return repo.updateSlotStatus(
      slotId,
      isActive,
    );
  }
}