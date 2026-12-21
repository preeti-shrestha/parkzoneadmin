import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/entity/user_entity.dart';
import 'package:parkzoneadmin/features/head-admin-dashboard/domain/usecase/get_users.dart';
import 'package:parkzoneadmin/utils/scaffold_message.dart';

class GetUsersProvider with ChangeNotifier {
  final GetUsers getUsersUseCase;

  GetUsersProvider(this.getUsersUseCase) {
    _listenToAuthChanges();
  }

  List<UserEntity> verifiedUsers = [];
  List<UserEntity> unverifiedUsers = [];

  bool loading = false;

  StreamSubscription<List<UserEntity>>? _userSubscription;
  StreamSubscription<User?>? _authSubscription;

  void _listenToAuthChanges() {
    _authSubscription =
        FirebaseAuth.instance.authStateChanges().listen((user) {
          _userSubscription?.cancel();
          _userSubscription = null;

          if (user == null) {
            verifiedUsers = [];
            unverifiedUsers = [];
            loading = false;
            notifyListeners();
            return;
          }

          getUsers();
        });
  }

  void getUsers() {
    if (FirebaseAuth.instance.currentUser == null) {
      return;
    }

    loading = true;
    notifyListeners();

    _userSubscription?.cancel();

    _userSubscription = getUsersUseCase().listen(
          (users) {
        if (FirebaseAuth.instance.currentUser == null) {
          return;
        }

        verifiedUsers = users
            .where((e) => e.verificationStatus == 'verified')
            .toList();

        unverifiedUsers = users
            .where((e) => e.verificationStatus == 'pending')
            .toList();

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

  @override
  void dispose() {
    _userSubscription?.cancel();
    _authSubscription?.cancel();
    super.dispose();
  }
}