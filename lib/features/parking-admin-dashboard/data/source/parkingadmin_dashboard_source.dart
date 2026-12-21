import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/data/model/booking_model.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/data/model/slot_model.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/data/model/user_model.dart';

class ParkingAdminDashboardSource {
  FirebaseAuth auth = FirebaseAuth.instance;
  FirebaseFirestore db = FirebaseFirestore.instance;

  String? get currentAdminId => auth.currentUser?.uid;

  Stream<List<SlotModel>> getSlots() {
    final adminId = currentAdminId;

    if (adminId == null) {
      return Stream.value([]);
    }

    return db
        .collection('parkings')
        .where('parkingAdminId', isEqualTo: adminId)
        .limit(1)
        .snapshots()
        .asyncExpand((parkingSnapshot) {
      if (parkingSnapshot.docs.isEmpty) {
        return Stream.value([]);
      }

      final parkingId = parkingSnapshot.docs.first['parkingId'];

      return db
          .collection('slots')
          .where('parkingId', isEqualTo: parkingId)
          .snapshots()
          .map(
            (slots) => slots.docs
            .map((e) => SlotModel.fromJson(e.data()))
            .toList(),
      );
    });
  }

  Future<void> updateSlots(
      int twoWheelerSlot,
      int fourWheelerSlot,
      ) async {
    final adminId = currentAdminId;

    if (adminId == null) {
      throw Exception('Admin not logged in');
    }

    final parkingSnapshot = await db
        .collection('parkings')
        .where('parkingAdminId', isEqualTo: adminId)
        .limit(1)
        .get();

    if (parkingSnapshot.docs.isEmpty) {
      throw Exception('Parking Not Found');
    }

    final parkingDoc = parkingSnapshot.docs.first;
    final parkingId = parkingDoc['parkingId'];

    int currentTwo = parkingDoc['totalTwoWheelerSlots'] ?? 0;
    int currentFour = parkingDoc['totalFourWheelerSlots'] ?? 0;

    final batch = db.batch();

    for (int i = 1; i <= twoWheelerSlot; i++) {
      final slotNumber = currentTwo + i;
      final slotId = 'TW-${currentTwo + i}';
      final slotDocId = '${parkingId}_$slotId';

      final slot = SlotModel(
        slotId: slotId,
        parkingId: parkingId,
        vehicleType: 'TwoWheeler',
        slotNumber: slotNumber,
        isActive: true,
      );

      batch.set(
        db.collection('slots').doc(slotDocId),
        slot.toJson(),
      );
    }

    for (int i = 1; i <= fourWheelerSlot; i++) {
      final slotNumber = currentFour + i;
      final slotId = 'FW-${currentFour + i}';
      final slotDocId = '${parkingId}_$slotId';

      final slot = SlotModel(
        slotId: slotId,
        parkingId: parkingId,
        vehicleType: 'FourWheeler',
        slotNumber: slotNumber,
        isActive: true,
      );

      batch.set(
        db.collection('slots').doc(slotDocId),
        slot.toJson(),
      );
    }

    batch.update(
      parkingDoc.reference,
      {
        'totalTwoWheelerSlots':
        currentTwo + twoWheelerSlot,
        'totalFourWheelerSlots':
        currentFour + fourWheelerSlot,
        'totalSlots':
        (currentTwo + twoWheelerSlot) +
            currentFour +
            fourWheelerSlot,
      },
    );

    await batch.commit();
  }

  Stream<List<BookingModel>> getBookings() {
    final adminId = currentAdminId;

    if (adminId == null) {
      return Stream.value([]);
    }

    return db
        .collection('parkings')
        .where('parkingAdminId', isEqualTo: adminId)
        .limit(1)
        .snapshots()
        .asyncExpand((parkingSnapshot) {
      if (parkingSnapshot.docs.isEmpty) {
        return Stream.value([]);
      }

      final parkingId = parkingSnapshot.docs.first['parkingId'];

      return db
          .collection('bookings')
          .where('parkingId', isEqualTo: parkingId)
          .snapshots()
          .map(
            (bookings) => bookings.docs
            .map((e) => BookingModel.fromJson(e.data()))
            .toList(),
      );
    });
  }

  Future<List<UserModel>> getUsersByIds(
      List<String> userIds,
      ) async {
    if (userIds.isEmpty) {
      return [];
    }

    final users = <UserModel>[];

    for (int i = 0; i < userIds.length; i += 30) {
      final ids = userIds.skip(i).take(30).toList();

      final snapshot = await db
          .collection('users')
          .where(
        'userId',
        whereIn: ids,
      )
          .get();

      users.addAll(
        snapshot.docs.map(
              (doc) => UserModel.fromJson(doc.data()),
        ),
      );
    }

    return users;
  }

  Future<void> updateSlotStatus(
      String slotId,
      bool isActive,
      ) async {
    final adminId = currentAdminId;

    if (adminId == null) {
      throw Exception('Admin not logged in');
    }

    final parkingSnapshot = await db
        .collection('parkings')
        .where(
      'parkingAdminId',
      isEqualTo: adminId,
    )
        .limit(1)
        .get();

    if (parkingSnapshot.docs.isEmpty) {
      throw Exception('Parking Not Found');
    }

    final parkingId = parkingSnapshot.docs.first['parkingId'];
    final slotDocId = '${parkingId}_$slotId';
    await db
        .collection('slots')
        .doc(slotDocId)
        .update({
      'isActive': isActive,
    });
  }

  Future<void> updateBookingStatus(
      String bookingId,
      String status,
      ) async {
    if (auth.currentUser == null) {
      throw Exception('Admin not logged in');
    }

    await db
        .collection('bookings')
        .doc(bookingId)
        .update({
      'bookingStatus': status,
    });
  }
}