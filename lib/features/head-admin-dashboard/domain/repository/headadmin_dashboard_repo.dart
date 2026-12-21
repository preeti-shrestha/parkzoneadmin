import 'package:parkzoneadmin/features/head-admin-dashboard/data/model/admin_model.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/data/model/parking_model.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/data/source/headadmin_dashboard_source.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/entity/user_entity.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/repository/headadmin_dashboard_repo.dart';

import '../../../head-admin-dashboard/domain/entity/admin_entity.dart';
import '../../../head-admin-dashboard/domain/entity/booking_entity.dart';
import '../../domain/entity/parking_entity.dart';
abstract class HeadAdminDashboardRepo {
  Future<void> createParkingAdminAndLocation({
    required AdminEntity admin,
    required ParkingEntity parking,
    required String password,
  });

  Future<bool> adminEmailExists(String email);

  Future<bool> adminNameExists(String name);

  Future<bool> parkingLocationNameExists(String locationName);

  Future<bool> parkingLocationCoordinatesExist(
      double latitude,
      double longitude,
      );

  Stream<List<AdminEntity>> getAdmin();

  Stream<List<ParkingEntity>> getLocation();

  Stream<List<UserEntity>> getUsers();

  Stream<List<BookingEntity>> getBookings();
}