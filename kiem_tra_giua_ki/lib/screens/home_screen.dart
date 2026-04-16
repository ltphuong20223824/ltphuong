import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Import các Provider
import '../providers/news_provider.dart';
import '../providers/auth_provider.dart'; // Đã thêm AuthProvider

// Import các Screen
import 'detail_screen.dart';
import 'favorite_screen.dart';
import 'welcome_screen.dart';
import 'settings_screen.dart';
import 'login_screen.dart'; // Đã thêm LoginScreen

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<NewsProvider>(context, listen: false).fetchNews());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final newsProv = Provider.of<NewsProvider>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      drawer: _buildDrawer(context),
      body: RefreshIndicator(
        onRefresh: () => newsProv.fetchNews(isRefresh: true),
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverAppBar(
              expandedHeight: 120.0,
              floating: true,
              pinned: true,
              elevation: 0,
              backgroundColor: Colors.blueAccent,
              flexibleSpace: const FlexibleSpaceBar(
                title: Text("TIN TỨC MỚI",
                    style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 1.2)),
                centerTitle: true,
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.favorite_rounded, color: Colors.white),
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const FavoriteScreen()),
                  ),
                )
              ],
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (value) {
                      setState(() {});
                      newsProv.searchNews(value);
                    },
                    decoration: InputDecoration(
                      hintText: "Tìm bài viết của Phương...",
                      prefixIcon: const Icon(Icons.search, color: Colors.blueAccent),
                      suffixIcon: _searchController.text.isNotEmpty
                          ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          newsProv.searchNews("");
                          setState(() {});
                        },
                      )
                          : null,
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                  ),
                ),
              ),
            ),
            newsProv.isLoading
                ? const SliverFillRemaining(
              child: Center(child: CircularProgressIndicator()),
            )
                : newsProv.items.isEmpty
                ? const SliverFillRemaining(
              child: Center(child: Text("Không tìm thấy kết quả phù hợp")),
            )
                : SliverList(
              delegate: SliverChildBuilderDelegate(
                    (ctx, i) => _buildNewsCard(context, newsProv.items[i]),
                childCount: newsProv.items.length,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNewsCard(BuildContext context, item) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4)
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: Hero(
          tag: 'img-${item.id}',
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              item.imageUrl,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  Container(width: 80, height: 80, color: Colors.grey[200], child: const Icon(Icons.broken_image)),
            ),
          ),
        ),
        title: Text(
          item.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
            item.description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis
        ),
        onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => DetailScreen(news: item))
        ),
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            accountName: const Text(
              "Lê Thị Phương",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            accountEmail: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: const [
                Text("MSSV: 20223824"),
                Text(
                  "Lớp: CĐTN2.03.K13.07.LH.C04.1_LT.1_TH",
                  style: TextStyle(fontSize: 11),
                ),
              ],
            ),
            currentAccountPicture: const CircleAvatar(
              backgroundColor: Colors.white,
              child: Text(
                  "P",
                  style: TextStyle(fontSize: 30, color: Colors.blueAccent, fontWeight: FontWeight.bold)
              ),
            ),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blueAccent, Colors.blue],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home_rounded, color: Colors.blue),
            title: const Text("Trang chủ"),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: const Icon(Icons.favorite_rounded, color: Colors.red),
            title: const Text("Tin yêu thích"),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (_) => const FavoriteScreen()));
            },
          ),
          ListTile(
            leading: const Icon(Icons.settings_rounded, color: Colors.grey),
            title: const Text("Cài đặt"),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsScreen()));
            },
          ),
          const Spacer(),
          const Divider(),
          // ĐÃ CẬP NHẬT: Nút Đăng xuất thay thế nút quay về màn hình chào
          ListTile(
            leading: const Icon(Icons.logout_rounded, color: Colors.red),
            title: const Text("Đăng xuất"),
            onTap: () {
              // Xử lý đăng xuất qua AuthProvider
              Provider.of<AuthProvider>(context, listen: false).logout();

              // Chuyển hướng về Login và xóa toàn bộ các màn hình trước đó
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                    (route) => false,
              );
            },
          ),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
                "Phiên bản 1.0.2 - SV: Lê Thị Phương",
                style: TextStyle(color: Colors.grey, fontSize: 11)
            ),
          ),
        ],
      ),
    );
  }
}