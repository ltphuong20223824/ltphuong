import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Lắng nghe sự thay đổi từ SettingsProvider
    final settings = Provider.of<SettingsProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Cài đặt hệ thống"),
        centerTitle: true,
        elevation: 0,
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        children: [
          _buildSectionTitle("GIAO DIỆN"),
          _buildCard([
            SwitchListTile(
              secondary: const Icon(Icons.dark_mode, color: Colors.indigo),
              title: const Text("Chế độ tối (Dark Mode)"),
              subtitle: const Text("Chuyển sang giao diện tối để bảo vệ mắt"),
              value: settings.isDarkMode,
              onChanged: (val) => settings.toggleTheme(val),
            ),
          ]),

          _buildSectionTitle("THÔNG BÁO & BẢO MẬT"),
          _buildCard([
            SwitchListTile(
              secondary: const Icon(Icons.notifications_active, color: Colors.orange),
              title: const Text("Thông báo tin tức"),
              value: settings.isNotificationEnabled,
              onChanged: (val) => settings.toggleNotifications(val),
            ),
            const Divider(height: 1),
            ListTile(
              leading: const Icon(Icons.language, color: Colors.blue),
              title: const Text("Ngôn ngữ"),
              trailing: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text("Tiếng Việt ", style: TextStyle(color: Colors.grey)),
                  Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
                ],
              ),
              onTap: () {},
            ),
          ]),

          _buildSectionTitle("THÔNG TIN"),
          _buildCard([
            ListTile(
              leading: const Icon(Icons.info_outline, color: Colors.green),
              title: const Text("Về ứng dụng"),
              subtitle: const Text("Phát triển bởi Lê Thị Phương"),
              trailing: const Text("v1.0.1", style: TextStyle(fontWeight: FontWeight.bold)),
              onTap: () {},
            ),
            const Divider(height: 1),
            ListTile(
              leading: const Icon(Icons.school_outlined, color: Colors.purple),
              title: const Text("Thông tin sinh viên"),
              subtitle: const Text("20223824 - CĐTN2.03.K13"),
              onTap: () {},
            ),
          ]),
        ],
      ),
    );
  }

  // Widget bổ trợ để tạo tiêu đề nhóm
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
      child: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blueAccent, letterSpacing: 1.1, fontSize: 13),
      ),
    );
  }

  // Widget bổ trợ để tạo hiệu ứng thẻ Card cho nhóm cài đặt
  Widget _buildCard(List<Widget> children) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(children: children),
    );
  }
}