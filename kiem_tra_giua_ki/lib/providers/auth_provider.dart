import 'package:flutter/material.dart';

class AuthProvider with ChangeNotifier {
  bool _isLoggedIn = false;
  String _username = "";

  bool get isLoggedIn => _isLoggedIn;
  String get username => _username;

  // Giả lập đăng nhập
  Future<bool> login(String user, String pass) async {
    await Future.delayed(const Duration(seconds: 1)); // Chờ 1 giây
    if (user.isNotEmpty && pass.length >= 6) {
      _isLoggedIn = true;
      _username = user;
      notifyListeners();
      return true;
    }
    return false;
  }

  // Đăng xuất
  void logout() {
    _isLoggedIn = false;
    _username = "";
    notifyListeners();
  }
}