import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/entity/slot_entity.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/repository/parkingadmin_dashboard_repo.dart';

class GetSlots {
  final ParkingAdminDashboardRepo dashboardRepo;
  GetSlots(this.dashboardRepo);
  Stream<List<SlotEntity>> call(){
    return dashboardRepo.getSlots();
  }
}