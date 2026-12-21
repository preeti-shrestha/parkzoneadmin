import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/entity/booking_entity.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/repository/parkingadmin_dashboard_repo.dart';

class GetBookings {
  final ParkingAdminDashboardRepo repo;
  GetBookings(this.repo);
  Stream<List<BookingEntity>> call(){
    return repo.getBookings();
  }
}