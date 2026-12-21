import 'package:parkzoneadmin/features/head-admin-dashboard/domain/entity/user_entity.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/repository/headadmin_dashboard_repo.dart';

class GetUsers {
  final HeadAdminDashboardRepo dashboardRepo;
  GetUsers(this.dashboardRepo);

  Stream<List<UserEntity>> call(){
    return  dashboardRepo.getUsers();
  }

}