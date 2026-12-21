import 'package:parkzoneadmin/features/head-admin-dashboard/domain/entity/admin_entity.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/repository/headadmin_dashboard_repo.dart';

class GetAdmin {
  final HeadAdminDashboardRepo dashboardRepo;
  GetAdmin(this.dashboardRepo);
  Stream<List<AdminEntity>> call(){
    return dashboardRepo.getAdmin();
  }
}