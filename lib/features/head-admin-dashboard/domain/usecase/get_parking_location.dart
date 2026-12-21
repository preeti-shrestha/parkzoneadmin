import 'package:parkzoneadmin/features/head-admin-dashboard/domain/entity/parking_entity.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/repository/headadmin_dashboard_repo.dart';

class GetParkingLocation {
  final HeadAdminDashboardRepo dashboardRepo;
  GetParkingLocation(this.dashboardRepo);
  Stream<List<ParkingEntity>> call(){
    return dashboardRepo.getLocation();
  }
}