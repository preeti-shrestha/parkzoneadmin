import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/entity/booking_entity.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/entity/slot_entity.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/entity/user_entity.dart';

abstract class ParkingAdminDashboardRepo {
  Stream<List<SlotEntity>> getSlots();
  Future<void> updateSlots(int twoWheelerSlot,int fourWheelerSlot);
  Stream<List<BookingEntity>> getBookings();
  Future<List<UserEntity>> getUsersByIds(
      List<String> userIds,
      );
  Future<void> updateSlotStatus(
      String slotId,
      bool isActive,
      );
  Future<void> updateBookingStatus(
      String bookingId,
      String status,
      );
}