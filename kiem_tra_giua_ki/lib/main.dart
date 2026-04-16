import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// --- IMPORT PROVIDERS ---
import 'providers/news_provider.dart';
import 'providers/settings_provider.dart';
import 'providers/auth_provider.dart'; // Đã thêm AuthProvider

// --- IMPORT SCREENS ---
import 'screens/welcome_screen.dart';

void main() {
  // Đảm bảo các dịch vụ của Flutter được khởi tạo trước khi chạy Provider
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    // Sử dụng MultiProvider để quản lý toàn bộ trạng thái của ứng dụng
    MultiProvider(
      providers: [
        // Quản lý trạng thái Đăng nhập
        ChangeNotifierProvider(create: (_) => AuthProvider()),

        // Quản lý dữ liệu Tin tức (Tự động tải tin khi khởi chạy)
        ChangeNotifierProvider(create: (_) => NewsProvider()..fetchNews()),

        // Quản lý cài đặt Giao diện (Dark/Light mode)
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Lắng nghe trạng thái Dark Mode từ SettingsProvider
    final settings = Provider.of<SettingsProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // Tiêu đề ứng dụng mang dấu ấn cá nhân của Phương
      title: 'News App - Lê Thị Phương - 20223824',

      // --- CẤU HÌNH THEME (GIAO DIỆN) ---
      themeMode: settings.isDarkMode ? ThemeMode.dark : ThemeMode.light,

      // Giao diện Sáng (Light Mode)
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blueAccent,
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blueAccent,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        ),
      ),

      // Giao diện Tối (Dark Mode)
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blueAccent,
          brightness: Brightness.dark,
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.grey[900],
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),
        scaffoldBackgroundColor: const Color(0xFF121212),
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        ),
      ),

      // Màn hình khởi đầu: WelcomeScreen
      // (Từ WelcomeScreen, Phương nhớ sửa nút Bắt đầu dẫn sang LoginScreen nhé)
      home: const WelcomeScreen(),
    );
  }
}