import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/repository/parkingadmin_dashboard_repo.dart';

class UpdateSlot {
  final ParkingAdminDashboardRepo repo;
  UpdateSlot(this.repo);
  Future<void> call(int twoWheelerSlot, int fourWheelerSlot)async{
    await repo.updateSlots(twoWheelerSlot, fourWheelerSlot);
  }
}