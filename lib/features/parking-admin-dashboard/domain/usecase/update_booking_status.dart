import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/repository/parkingadmin_dashboard_repo.dart';

class UpdateBookingStatus {
  final ParkingAdminDashboardRepo repo;

  UpdateBookingStatus(this.repo);

  Future<void> call(
      String bookingId,
      String status,
      ) {
    return repo.updateBookingStatus(
      bookingId,
      status,
    );
  }
}