import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/entity/slot_entity.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/usecase/get_slots.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/usecase/update_slot.dart';
import 'package:parkzoneadmin/features/parking-admin-dashboard/domain/usecase/update_slot_status.dart';
import 'package:parkzoneadmin/utils/scaffold_message.dart';

class SlotProvider with ChangeNotifier {
  final GetSlots getSlotsUseCase;
  final UpdateSlot updateSlotUseCase;
  final UpdateSlotStatus updateSlotStatusUseCase;

  SlotProvider(
      this.getSlotsUseCase,
      this.updateSlotUseCase,
      this.updateSlotStatusUseCase,
      ) {
    _listenToAuthChanges();
  }

  bool loading = false;

  void _loading(bool value) {
    loading = value;
    notifyListeners();
  }

  List<SlotEntity> slots = [];

  StreamSubscription<List<SlotEntity>>? _slotSubscription;
  StreamSubscription<User?>? _authSubscription;

  void _listenToAuthChanges() {
    _authSubscription =
        FirebaseAuth.instance.authStateChanges().listen((user) {
          _slotSubscription?.cancel();
          _slotSubscription = null;

          if (user == null) {
            slots = [];
            loading = false;
            notifyListeners();
            return;
          }

          getSlots();
        });
  }

  void getSlots() {
    if (FirebaseAuth.instance.currentUser == null) {
      return;
    }

    loading = true;
    notifyListeners();

    _slotSubscription?.cancel();

    _slotSubscription = getSlotsUseCase().listen(
          (locationSlots) {
        if (FirebaseAuth.instance.currentUser == null) {
          return;
        }

        slots = locationSlots;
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

  List<SlotEntity> get twoWheelerSlots {
    final list = slots
        .where((slot) => slot.vehicleType == 'TwoWheeler')
        .toList();

    list.sort(
          (a, b) => a.slotNumber!.compareTo(b.slotNumber!),
    );

    return list;
  }

  List<SlotEntity> get fourWheelerSlots {
    final list = slots
        .where((slot) => slot.vehicleType == 'FourWheeler')
        .toList();

    list.sort(
          (a, b) => a.slotNumber!.compareTo(b.slotNumber!),
    );

    return list;
  }

  int get totalSlots => slots.length;

  int get totalTwoWheelerSlots => twoWheelerSlots.length;

  int get totalFourWheelerSlots => fourWheelerSlots.length;

  Future<void> updateSlots(
      int twoWheelerSlot,
      int fourWheelerSlot,
      ) async {
    try {
      _loading(true);

      await updateSlotUseCase(
        twoWheelerSlot,
        fourWheelerSlot,
      );
    } catch (e) {
      showMsg(e.toString());
    } finally {
      _loading(false);
    }
  }

  Future<void> updateSlotStatus(
      String slotId,
      bool isActive,
      ) async {
    try {
      _loading(true);

      await updateSlotStatusUseCase(
        slotId,
        isActive,
      );
    } catch (e) {
      showMsg(e.toString());
    } finally {
      _loading(false);
    }
  }

  @override
  void dispose() {
    _slotSubscription?.cancel();
    _authSubscription?.cancel();
    super.dispose();
  }
}