import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/entity/user_entity.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/repository/parkingadmin_dashboard_repo.dart';

class GetUsersByIds {
  final ParkingAdminDashboardRepo repo;

  GetUsersByIds(this.repo);

  Future<List<UserEntity>> call(
      List<String> userIds,
      ) {
    return repo.getUsersByIds(userIds);
  }
}