import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/data/model/admin_model.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/data/model/parking_model.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/data/model/user_model.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/data/model/booking_model.dart';

class HeadAdminDashboardSource {
  FirebaseAuth auth = FirebaseAuth.instance;
  FirebaseFirestore db = FirebaseFirestore.instance;

  Future<void> createParkingAdminAndLocation({
    required AdminModel admin,
    required ParkingModel parking,
    required String password,
  }) async {
    final credential = await auth.createUserWithEmailAndPassword(
      email: admin.adminEmail,
      password: password,
    );

    final parkingAdminId = credential.user!.uid;
    final parkingId = db.collection('parkings').doc().id;

    final AdminModel finalAdmin = AdminModel(
      adminId: parkingAdminId,
      adminName: admin.adminName,
      adminEmail: admin.adminEmail,
      adminRole: admin.adminRole,
      parkingId: parkingId,
    );

    final ParkingModel finalParking = ParkingModel(
      parkingId: parkingId,
      parkingAdminId: parkingAdminId,
      parkingLocationName: parking.parkingLocationName,
      parkingLocationLatitude: parking.parkingLocationLatitude,
      parkingLocationLongitude: parking.parkingLocationLongitude,
      totalSlots: parking.totalSlots,
      totalTwoWheelerSlots: parking.totalTwoWheelerSlots,
      totalFourWheelerSlots: parking.totalFourWheelerSlots,
      isActive: parking.isActive,
      createdAt: parking.createdAt,
    );

    try {
      await db
          .collection('admins')
          .doc(parkingAdminId)
          .set(finalAdmin.toJson());

      await db
          .collection('parkings')
          .doc(parkingId)
          .set(finalParking.toJson());
    } on FirebaseException catch (e) {
      throw e.message.toString();
    } catch (e) {
      throw e.toString();
    }
  }

  Future<bool> adminEmailExists(String email) async {
    final normalizedEmail = email.trim().toLowerCase();

    final snapshot = await db
        .collection('admins')
        .where('role', isEqualTo: 'parkingadmin')
        .get();

    return snapshot.docs.any(
          (doc) =>
      (doc.data()['email'] ?? '').toString().trim().toLowerCase() ==
          normalizedEmail,
    );
  }

  Future<bool> adminNameExists(String name) async {
    final normalizedName = name.trim().toLowerCase();

    final snapshot = await db
        .collection('admins')
        .where('role', isEqualTo: 'parkingadmin')
        .get();

    return snapshot.docs.any(
          (doc) =>
      (doc.data()['name'] ?? '').toString().trim().toLowerCase() ==
          normalizedName,
    );
  }

  Future<bool> parkingLocationNameExists(String locationName) async {
    final normalizedName = locationName.trim().toLowerCase();

    final snapshot = await db.collection('parkings').get();

    return snapshot.docs.any(
          (doc) =>
      (doc.data()['parkingLocationName'] ?? '')
          .toString()
          .trim()
          .toLowerCase() ==
          normalizedName,
    );
  }

  Future<bool> parkingLocationCoordinatesExist(
      double latitude,
      double longitude,
      ) async {
    final locations = await getLocation().first;

    for (final location in locations) {
      if (location.parkingLocationLatitude == null ||
          location.parkingLocationLongitude == null) {
        continue;
      }

      final distance = haversineDistance(
        latitude,
        longitude,
        location.parkingLocationLatitude!,
        location.parkingLocationLongitude!,
      );

      if (distance <= 0.1) {
        return true;
      }
    }

    return false;
  }

  double haversineDistance(
      double latitude1,
      double longitude1,
      double latitude2,
      double longitude2,
      ) {
    const earthRadius = 6371.0;

    final latitudeDifference =
    _degreesToRadians(latitude2 - latitude1);

    final longitudeDifference =
    _degreesToRadians(longitude2 - longitude1);

    final a =
        sin(latitudeDifference / 2) *
            sin(latitudeDifference / 2) +
            cos(_degreesToRadians(latitude1)) *
                cos(_degreesToRadians(latitude2)) *
                sin(longitudeDifference / 2) *
                sin(longitudeDifference / 2);

    final c = 2 * atan2(sqrt(a), sqrt(1 - a));

    return earthRadius * c;
  }

  double _degreesToRadians(double degrees) {
    return degrees * pi / 180;
  }

  Stream<List<AdminModel>> getAdmin() {
    final response = db
        .collection('admins')
        .where('role', isEqualTo: 'parkingadmin')
        .snapshots();

    return response.map(
          (snapshot) => snapshot.docs
          .map((e) => AdminModel.fromJson(e.data()))
          .toList(),
    );
  }

  Stream<List<ParkingModel>> getLocation() {
    final response = db.collection('parkings').snapshots();

    return response.map(
          (snapshot) => snapshot.docs
          .map((e) => ParkingModel.fromJson(e.data()))
          .toList(),
    );
  }

  Stream<List<UserModel>> getUsers() {
    final response = db.collection('users').snapshots();

    return response.map(
          (snapshot) => snapshot.docs
          .map((e) => UserModel.fromJson(e.data()))
          .toList(),
    );
  }

  Stream<List<BookingModel>> getBookings() {
    return db
        .collection('bookings')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
          .map((e) => BookingModel.fromJson(e.data()))
          .toList(),
    );
  }
}