import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/entity/admin_entity.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/entity/parking_entity.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/usecase/check_admin_email.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/usecase/check_admin_name.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/usecase/check_location_coordinates.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/usecase/check_location_name.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/usecase/create_parking_admin_and_location.dart';
import 'package:parkzoneadmin/utils/scaffold_message.dart';

class AddLocationProvider with ChangeNotifier {
  final CreateParkingAdminAndLocation createParkingAdminAndLocationUseCase;
  final CheckAdminEmail checkAdminEmailUseCase;
  final CheckAdminName checkAdminNameUseCase;
  final CheckLocationName checkLocationNameUseCase;
  final CheckLocationCoordinates checkLocationCoordinatesUseCase;

  AddLocationProvider(
      this.createParkingAdminAndLocationUseCase,
      this.checkAdminEmailUseCase,
      this.checkAdminNameUseCase,
      this.checkLocationNameUseCase,
      this.checkLocationCoordinatesUseCase,
      );

  bool loading = false;

  int currentStep = 0;

  double? latitude;
  double? longitude;

  void nextStep() {
    if (currentStep < 1) {
      currentStep++;
      notifyListeners();
    }
  }

  void previousStep() {
    if (currentStep > 0) {
      currentStep--;
      notifyListeners();
    }
  }

  void setLocation(
      double lat,
      double lng,
      ) {
    latitude = lat;
    longitude = lng;
    notifyListeners();
  }

  Future<bool> validateAdmin({
    required String adminName,
    required String adminEmail,
  }) async {
    try {
      loading = true;
      notifyListeners();

      final emailExists = await checkAdminEmailUseCase(
        adminEmail.trim().toLowerCase(),
      );

      if (emailExists) {
        showMsg('An admin with this email already exists.');
        return false;
      }

      final nameExists = await checkAdminNameUseCase(
        adminName.trim(),
      );

      if (nameExists) {
        showMsg('An admin with this name already exists.');
        return false;
      }

      return true;
    } catch (e) {
      showMsg(e.toString());
      return false;
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<bool> validateLocation({
    required String locationName,
  }) async {
    if (latitude == null || longitude == null) {
      showMsg('Please Select Location on Map');
      return false;
    }

    try {
      loading = true;
      notifyListeners();

      final nameExists = await checkLocationNameUseCase(
        locationName.trim(),
      );

      if (nameExists) {
        showMsg('A parking location with this name already exists.');
        return false;
      }

      final coordinatesExist =
      await checkLocationCoordinatesUseCase(
        latitude!,
        longitude!,
      );

      if (coordinatesExist) {
        showMsg(
          'A parking location already exists at these coordinates.',
        );
        return false;
      }

      return true;
    } catch (e) {
      showMsg(e.toString());
      return false;
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<bool> createParkingAdminAndLocation({
    required String adminName,
    required String adminEmail,
    required String adminPassword,
    required String locationName,
    required int totalSlots,
    required int totalTwoWheelerSlots,
    required int totalFourWheelerSlots,
  }) async {
    try {
      loading = true;
      notifyListeners();

      final AdminEntity adminEntity = AdminEntity(
        adminId: '',
        adminRole: 'parkingadmin',
        adminEmail: adminEmail.trim().toLowerCase(),
        adminName: adminName.trim(),
        parkingId: '',
      );

      final ParkingEntity parkingEntity = ParkingEntity(
        parkingId: '',
        parkingAdminId: '',
        parkingLocationName: locationName.trim(),
        parkingLocationLatitude: latitude,
        parkingLocationLongitude: longitude,
        totalSlots: totalSlots,
        totalTwoWheelerSlots: totalTwoWheelerSlots,
        totalFourWheelerSlots: totalFourWheelerSlots,
        isActive: true,
        createdAt: DateTime.now(),
      );

      await createParkingAdminAndLocationUseCase(
        admin: adminEntity,
        parking: parkingEntity,
        password: adminPassword,
      );

      return true;
    } on FirebaseException catch (e) {
      showMsg(e.message ?? 'Something went wrong.');
      return false;
    } catch (e) {
      showMsg(e.toString());
      return false;
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}