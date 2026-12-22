import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/app_user.dart';
import '../services/auth_service.dart';

/// Knows who is logged in.
class UserProvider extends ChangeNotifier {
  final service = AuthService();
  StreamSubscription? _loginSub;
  StreamSubscription? _profileSub;

  bool loading = true;
  String? uid;
  AppUser? profile;

  bool get isAdmin => profile?.isAdmin ?? false;

  UserProvider() {
    _loginSub = service.userId.listen((id) {
      _profileSub?.cancel();
      uid = id;
      profile = null;
      loading = false;
      if (id != null) {
        _profileSub = service.profile(id).listen((user) {
          profile = user;
          notifyListeners();
        }, onError: (e) => debugPrint('Profile error: $e'));
      }
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _loginSub?.cancel();
    _profileSub?.cancel();
    super.dispose();
  }
}
