import 'package:parkzoneadmin/features/head-admin-dashboard/domain/entity/booking_entity.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/repository/headadmin_dashboard_repo.dart';
class GetAllBookings {

  final HeadAdminDashboardRepo repo;

  GetAllBookings(this.repo);

  Stream<List<BookingEntity>> call() {
    return repo.getBookings();
  }
}