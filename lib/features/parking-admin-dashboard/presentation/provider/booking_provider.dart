import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/entity/booking_entity.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/usecase/get_bookings.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/usecase/get_users_by_ids.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/usecase/update_booking_status.dart';
import 'package:parkzoneadmin/utils/scaffold_message.dart';

class BookingProvider with ChangeNotifier {
  final GetBookings getBookingsUseCase;
  final UpdateBookingStatus updateBookingStatusUseCase;
  final GetUsersByIds getUsersByIdsUseCase;

  BookingProvider(
      this.getBookingsUseCase,
      this.updateBookingStatusUseCase,
      this.getUsersByIdsUseCase,
      ) {
    _listenToAuthChanges();
  }

  bool loading = false;

  List<BookingEntity> bookings = [];

  Map<String, String> userNames = {};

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
            userNames = {};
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
          (data) async {
        if (FirebaseAuth.instance.currentUser == null) {
          return;
        }

        bookings = List<BookingEntity>.from(data);

        bookings.sort(
              (a, b) => b.bookedAt!.compareTo(a.bookedAt!),
        );

        await getBookingUsers(bookings);

        if (FirebaseAuth.instance.currentUser == null) {
          return;
        }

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

  Future<void> getBookingUsers(
      List<BookingEntity> bookings,
      ) async {
    if (FirebaseAuth.instance.currentUser == null) {
      return;
    }

    final userIds = bookings
        .map((booking) => booking.userId)
        .whereType<String>()
        .toSet()
        .toList();

    if (userIds.isEmpty) {
      userNames = {};
      return;
    }

    try {
      final users = await getUsersByIdsUseCase(userIds);

      if (FirebaseAuth.instance.currentUser == null) {
        return;
      }

      userNames = {
        for (final user in users)
          if (user.userId != null)
            user.userId!: user.userName ?? 'Unknown User',
      };
    } catch (e) {
      if (FirebaseAuth.instance.currentUser == null) {
        return;
      }

      showMsg(e.toString());
    }
  }

  List<BookingEntity> get currentBookings {
    final now = DateTime.now();

    return bookings.where((booking) {
      return booking.startTime!.isBefore(now) &&
          booking.endTime!.isAfter(now);
    }).toList();
  }

  List<BookingEntity> get upcomingBookings {
    final now = DateTime.now();

    return bookings.where((booking) {
      return booking.startTime!.isAfter(now);
    }).toList();
  }

  List<BookingEntity> get completedBookings {
    final now = DateTime.now();

    return bookings.where((booking) {
      return booking.endTime!.isBefore(now);
    }).toList();
  }

  bool isOccupied(String slotId) {
    final now = DateTime.now();

    return bookings.any((booking) {
      if (booking.slotId != slotId) {
        return false;
      }

      if (booking.bookingStatus != 'pending' &&
          booking.bookingStatus != 'approved') {
        return false;
      }

      return booking.startTime!.isBefore(now) &&
          booking.endTime!.isAfter(now);
    });
  }

  bool hasUpcomingBooking(String slotId) {
    final now = DateTime.now();

    return bookings.any((booking) {
      if (booking.slotId != slotId) {
        return false;
      }

      if (booking.bookingStatus != 'pending' &&
          booking.bookingStatus != 'approved') {
        return false;
      }

      return booking.startTime!.isAfter(now);
    });
  }

  Future<void> approveBooking(String bookingId) async {
    try {
      await updateBookingStatusUseCase(
        bookingId,
        'approved',
      );
    } catch (e) {
      showMsg(e.toString());
    }
  }

  String getUserName(String? userId) {
    if (userId == null) {
      return 'Unknown User';
    }

    return userNames[userId] ?? 'Unknown User';
  }

  @override
  void dispose() {
    _bookingSubscription?.cancel();
    _authSubscription?.cancel();
    _statusTimer?.cancel();
    super.dispose();
  }
}