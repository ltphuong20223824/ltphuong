import 'package:flutter/material.dart';

class SettingsProvider with ChangeNotifier {
  // Trạng thái mặc định
  bool _isDarkMode = false;
  bool _isNotificationEnabled = true;
  String _currentLanguage = "Tiếng Việt";

  // Getters để các màn hình truy vấn dữ liệu
  bool get isDarkMode => _isDarkMode;
  bool get isNotificationEnabled => _isNotificationEnabled;
  String get currentLanguage => _currentLanguage;

  // 1. Hàm chuyển đổi Theme (Dark/Light Mode)
  void toggleTheme(bool value) {
    if (_isDarkMode == value) return; // Tránh cập nhật thừa nếu giá trị không đổi
    _isDarkMode = value;

    // Logic nâng cấp: Có thể thêm lưu vào SharedPreferences tại đây
    // print("Đã chuyển sang chế độ: ${value ? 'Dark' : 'Light'}");

    notifyListeners(); // Cực kỳ quan trọng để file main.dart nhận biết và đổi màu app
  }

  // 2. Hàm bật/tắt thông báo
  void toggleNotifications(bool value) {
    _isNotificationEnabled = value;
    notifyListeners();
  }

  // 3. Hàm thay đổi ngôn ngữ (Nâng cấp thêm cho xịn)
  void setLanguage(String lang) {
    _currentLanguage = lang;
    notifyListeners();
  }

  // 4. Hàm reset cài đặt về mặc định (Tính năng hay để ghi điểm)
  void resetSettings() {
    _isDarkMode = false;
    _isNotificationEnabled = true;
    _currentLanguage = "Tiếng Việt";
    notifyListeners();
  }
}