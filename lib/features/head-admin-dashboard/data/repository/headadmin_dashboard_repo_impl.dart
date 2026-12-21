import 'package:parkzoneadmin/features/head-admin-dashboard/data/model/admin_model.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/data/model/parking_model.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/data/source/headadmin_dashboard_source.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/entity/user_entity.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/repository/headadmin_dashboard_repo.dart';

import '../../../head-admin-dashboard/domain/entity/admin_entity.dart';
import '../../../head-admin-dashboard/domain/entity/booking_entity.dart';
import '../../domain/entity/parking_entity.dart';

class HeadAdminDashboardRepoImpl implements HeadAdminDashboardRepo{
  final HeadAdminDashboardSource source;
  HeadAdminDashboardRepoImpl(this.source);
  @override
  Future<void> createParkingAdminAndLocation({
    required AdminEntity admin,
    required ParkingEntity parking,
    required String password
  })async {
    final AdminModel adminModel=AdminModel(
        adminId: admin.adminId,
        adminName: admin.adminName,
        adminEmail: admin.adminEmail,
        adminRole: admin.adminRole,
        parkingId: admin.parkingId
    );
    final ParkingModel parkingModel=ParkingModel(
        parkingId: parking.parkingId,
        parkingAdminId: parking.parkingAdminId,
        parkingLocationName: parking.parkingLocationName,
        parkingLocationLatitude: parking.parkingLocationLatitude,
        parkingLocationLongitude: parking.parkingLocationLongitude,
        totalSlots: parking.totalSlots,
        totalTwoWheelerSlots: parking.totalTwoWheelerSlots,
        totalFourWheelerSlots: parking.totalFourWheelerSlots,
        isActive: parking.isActive,
        createdAt: parking.createdAt
    );
    await source.createParkingAdminAndLocation(
        admin: adminModel,
        parking: parkingModel,
        password: password
    );
  }

  @override
  Future<bool> adminEmailExists(String email) {
    return source.adminEmailExists(email);
  }

  @override
  Future<bool> adminNameExists(String name) {
    return source.adminNameExists(name);
  }

  @override
  Future<bool> parkingLocationNameExists(String locationName) {
    return source.parkingLocationNameExists(locationName);
  }

  @override
  Future<bool> parkingLocationCoordinatesExist(
      double latitude,
      double longitude,
      ) {
    return source.parkingLocationCoordinatesExist(
      latitude,
      longitude,
    );
  }

  @override
  Stream<List<AdminEntity>> getAdmin() {
    return source.getAdmin();
  }

  @override
  Stream<List<ParkingEntity>> getLocation() {
    return source.getLocation();
  }

  @override
  Stream<List<UserEntity>> getUsers() {
    return source.getUsers();
  }

  @override
  Stream<List<BookingEntity>> getBookings() => source.getBookings();
}