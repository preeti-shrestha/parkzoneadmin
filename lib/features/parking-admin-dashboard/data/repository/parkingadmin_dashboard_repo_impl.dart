import 'package:parkzoneadmin/features/parking-admin-dashboard/data/source/parkingadmin_dashboard_source.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/entity/booking_entity.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/entity/user_entity.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/repository/parkingadmin_dashboard_repo.dart';

import '../../domain/entity/slot_entity.dart';

class ParkingAdminDashboardRepoImpl implements ParkingAdminDashboardRepo{
  final ParkingAdminDashboardSource source;
  ParkingAdminDashboardRepoImpl(this.source);

  @override
  Stream<List<SlotEntity>> getSlots(){
    return source.getSlots();
  }

  @override
  Future<void> updateSlots(int twoWheelerSlot, int fourWheelerSlot) async{
    return await source.updateSlots(twoWheelerSlot, fourWheelerSlot);
  }

  @override
  Stream<List<BookingEntity>> getBookings() {
    return source.getBookings();
  }
  @override
  Future<List<UserEntity>> getUsersByIds(
      List<String> userIds,
      ) async {
    return await source.getUsersByIds(userIds);
  }
  @override
  Future<void> updateSlotStatus(
      String slotId,
      bool isActive,
      ) async {
    return await source.updateSlotStatus(
      slotId,
      isActive,
    );
  }
  @override
  Future<void> updateBookingStatus(
      String bookingId,
      String status,
      ) async {
    return await source.updateBookingStatus(
      bookingId,
      status,
    );
  }
}