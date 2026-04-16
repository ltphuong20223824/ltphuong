import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/news_provider.dart';
import 'detail_screen.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Lắng nghe danh sách yêu thích từ Provider
    final favs = context.watch<NewsProvider>().favoriteItems;

    return Scaffold(
      backgroundColor: Colors.grey[50], // Nền sáng nhẹ cho sang trọng
      appBar: AppBar(
        title: const Text(
          "TIN TỨC ĐÃ LƯU",
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.1),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.redAccent,
        foregroundColor: Colors.white,
      ),
      body: favs.isEmpty
          ? _buildEmptyState() // Hiển thị khi danh sách trống
          : ListView.builder(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(vertical: 15),
        itemCount: favs.length,
        itemBuilder: (ctx, i) {
          final item = favs[i];

          // Tính năng vuốt để xóa nhanh
          return Dismissible(
            key: Key('fav-${item.id}'),
            direction: DismissDirection.endToStart,
            onDismissed: (direction) {
              context.read<NewsProvider>().toggleFavorite(item.id);
            },
            background: Container(
              margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 15),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(15),
              ),
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 20),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.delete_sweep, color: Colors.white, size: 30),
                  Text("Xóa", style: TextStyle(color: Colors.white, fontSize: 12)),
                ],
              ),
            ),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.all(12),
                leading: Hero(
                  tag: 'img-${item.id}',
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      item.imageUrl,
                      width: 80,
                      height: 80,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                title: Text(
                  item.title,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Row(
                    children: [
                      const Icon(Icons.access_time, size: 14, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(item.date, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                    ],
                  ),
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.favorite, color: Colors.red),
                  onPressed: () {
                    context.read<NewsProvider>().toggleFavorite(item.id);
                    _showDeleteSnackBar(context);
                  },
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => DetailScreen(news: item)),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }

  // ĐÃ SỬA: Sửa lỗi MainType thành MainAxisAlignment
  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Đã sửa lỗi ở đây
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.05),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.favorite_border_rounded, size: 100, color: Colors.red[100]),
            ),
            const SizedBox(height: 24),
            Text(
              "Chưa có tin yêu thích",
              style: TextStyle(fontSize: 20, color: Colors.grey[800], fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              "Những tin tức bạn yêu thích sẽ được lưu tại đây để đọc sau.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteSnackBar(BuildContext context) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text("Đã xóa khỏi danh sách yêu thích"),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(milliseconds: 1500),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        backgroundColor: Colors.black87,
      ),
    );
  }
}