import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/entity/admin_entity.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/entity/parking_entity.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/usecase/get_admin.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/usecase/get_parking_location.dart';
import 'package:parkzoneadmin/utils/scaffold_message.dart';

class LocationProvider with ChangeNotifier {
  final GetParkingLocation getParkingLocationUseCase;
  final GetAdmin getAdminUseCase;

  LocationProvider(
      this.getParkingLocationUseCase,
      this.getAdminUseCase,
      ) {
    _listenToAuthChanges();
  }

  List<ParkingEntity> parkingLocations = [];
  List<AdminEntity> parkingAdmin = [];

  bool loading = false;

  StreamSubscription<List<ParkingEntity>>? _parkingSubscription;
  StreamSubscription<List<AdminEntity>>? _adminSubscription;
  StreamSubscription<User?>? _authSubscription;

  void _listenToAuthChanges() {
    _authSubscription =
        FirebaseAuth.instance.authStateChanges().listen((user) {
          _parkingSubscription?.cancel();
          _parkingSubscription = null;

          _adminSubscription?.cancel();
          _adminSubscription = null;

          if (user == null) {
            parkingLocations = [];
            parkingAdmin = [];
            loading = false;
            notifyListeners();
            return;
          }

          getLocation();
        });
  }

  void getLocation() {
    if (FirebaseAuth.instance.currentUser == null) {
      return;
    }

    loading = true;
    notifyListeners();

    _parkingSubscription?.cancel();
    _adminSubscription?.cancel();

    _parkingSubscription = getParkingLocationUseCase().listen(
          (locations) {
        if (FirebaseAuth.instance.currentUser == null) {
          return;
        }

        parkingLocations = locations;
        loading = false;
        notifyListeners();
      },
      onError: (e) {
        if (FirebaseAuth.instance.currentUser == null) {
          return;
        }

        loading = false;
        showMsg(e.toString());
        notifyListeners();
      },
    );

    _adminSubscription = getAdminUseCase().listen(
          (admins) {
        if (FirebaseAuth.instance.currentUser == null) {
          return;
        }

        parkingAdmin = admins;
        loading = false;
        notifyListeners();
      },
      onError: (e) {
        if (FirebaseAuth.instance.currentUser == null) {
          return;
        }

        loading = false;
        showMsg(e.toString());
        notifyListeners();
      },
    );
  }

  String getAdminName(String parkingAdminId) {
    return parkingAdmin
        .firstWhere((e) => e.adminId == parkingAdminId)
        .adminName;
  }

  @override
  void dispose() {
    _parkingSubscription?.cancel();
    _adminSubscription?.cancel();
    _authSubscription?.cancel();
    super.dispose();
  }
}