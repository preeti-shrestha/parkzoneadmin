import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/entity/booking_entity.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/entity/parking_entity.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/usecase/get_all_bookings.dart';
import 'package:parkzoneadmin/utils/scaffold_message.dart';

class DashboardProvider with ChangeNotifier {
  final GetAllBookings getBookingsUseCase;

  DashboardProvider(this.getBookingsUseCase) {
    _listenToAuthChanges();
  }

  bool loading = false;

  List<BookingEntity> bookings = [];

  StreamSubscription<List<BookingEntity>>? _bookingSubscription;
  StreamSubscription<User?>? _authSubscription;

  Timer? _statusTimer;

  void _listenToAuthChanges() {
    _authSubscription =
        FirebaseAuth.instance.authStateChanges().listen((user) {
          _bookingSubscription?.cancel();
          _bookingSubscription = null;

          _statusTimer?.cancel();
          _statusTimer = null;

          if (user == null) {
            bookings = [];
            loading = false;
            notifyListeners();
            return;
          }

          getBookings();
        });
  }

  void getBookings() {
    if (FirebaseAuth.instance.currentUser == null) {
      return;
    }

    loading = true;
    notifyListeners();

    _bookingSubscription?.cancel();

    _bookingSubscription = getBookingsUseCase().listen(
          (data) {
        if (FirebaseAuth.instance.currentUser == null) {
          return;
        }

        bookings = data;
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

    _statusTimer?.cancel();

    _statusTimer = Timer.periodic(
      const Duration(seconds: 30),
          (_) {
        if (FirebaseAuth.instance.currentUser != null) {
          notifyListeners();
        }
      },
    );
  }

  int get totalBookings {
    return bookings.length;
  }

  int get totalPending {
    final now = DateTime.now();

    return bookings.where((booking) {
      if (booking.bookingStatus != 'pending') {
        return false;
      }

      if (booking.endTime == null) {
        return true;
      }

      return booking.endTime!.isAfter(now);
    }).length;
  }

  int get totalApproved {
    return bookings.where(
          (booking) => booking.bookingStatus == 'approved',
    ).length;
  }

  int get totalCancelled {
    final now = DateTime.now();

    return bookings.where((booking) {
      if (booking.bookingStatus == 'cancelled') {
        return true;
      }

      return booking.bookingStatus == 'pending' &&
          booking.endTime != null &&
          booking.endTime!.isBefore(now);
    }).length;
  }

  int get totalCompleted {
    final now = DateTime.now();

    return bookings.where((booking) {
      return booking.endTime != null &&
          booking.endTime!.isBefore(now);
    }).length;
  }

  int get totalCurrent {
    final now = DateTime.now();

    return bookings.where((booking) {
      return booking.startTime != null &&
          booking.endTime != null &&
          booking.startTime!.isBefore(now) &&
          booking.endTime!.isAfter(now);
    }).length;
  }

  int get totalUpcoming {
    final now = DateTime.now();

    return bookings.where((booking) {
      return booking.startTime != null &&
          booking.startTime!.isAfter(now);
    }).length;
  }

  int getBookingCountForLocation(String? parkingId) {
    if (parkingId == null) {
      return 0;
    }

    return bookings.where(
          (booking) => booking.parkingId == parkingId,
    ).length;
  }

  int getApprovedCountForLocation(String? parkingId) {
    if (parkingId == null) {
      return 0;
    }

    return bookings.where(
          (booking) =>
      booking.parkingId == parkingId &&
          booking.bookingStatus == 'approved',
    ).length;
  }

  int getCancelledCountForLocation(String? parkingId) {
    if (parkingId == null) {
      return 0;
    }

    final now = DateTime.now();

    return bookings.where((booking) {
      if (booking.parkingId != parkingId) {
        return false;
      }

      if (booking.bookingStatus == 'cancelled') {
        return true;
      }

      return booking.bookingStatus == 'pending' &&
          booking.endTime != null &&
          booking.endTime!.isBefore(now);
    }).length;
  }

  List<ParkingEntity> getMostBookedLocations(
      List<ParkingEntity> locations,
      ) {
    final sortedLocations = List<ParkingEntity>.from(locations);

    sortedLocations.sort(
          (a, b) => getBookingCountForLocation(b.parkingId).compareTo(
        getBookingCountForLocation(a.parkingId),
      ),
    );

    return sortedLocations;
  }

  @override
  void dispose() {
    _bookingSubscription?.cancel();
    _authSubscription?.cancel();
    _statusTimer?.cancel();
    super.dispose();
  }
}