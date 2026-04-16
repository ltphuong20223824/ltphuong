import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/news_model.dart';
import '../providers/news_provider.dart';

class DetailScreen extends StatelessWidget {
  final News news;

  const DetailScreen({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    // Sử dụng Consumer để màn hình tự vẽ lại ngay khi nhấn yêu thích
    return Consumer<NewsProvider>(
      builder: (context, newsProv, child) {
        // Kiểm tra trạng thái yêu thích mới nhất từ Provider
        final isFav = newsProv.favoriteItems.any((item) => item.id == news.id);

        return Scaffold(
          appBar: AppBar(
            title: const Text("Chi tiết tin tức"),
            centerTitle: true,
            actions: [
              IconButton(
                icon: Icon(
                  isFav ? Icons.favorite : Icons.favorite_border,
                  color: isFav ? Colors.red : null,
                ),
                onPressed: () {
                  newsProv.toggleFavorite(news.id);
                  _showSnippet(context, isFav);
                },
              ),
            ],
          ),
          body: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. Hình ảnh tiêu đề với hiệu ứng Hero
                Hero(
                  tag: 'img-${news.id}',
                  child: Container(
                    width: double.infinity,
                    height: 280,
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Image.network(
                      news.imageUrl,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return const Center(child: CircularProgressIndicator());
                      },
                      errorBuilder: (context, error, stackTrace) =>
                      const Center(child: Icon(Icons.broken_image, size: 50)),
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 2. Tiêu đề
                      Text(
                        news.title,
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(height: 12),

                      // 3. Ngày đăng & Tác giả
                      Row(
                        children: [
                          const Icon(Icons.calendar_today, size: 14, color: Colors.blueAccent),
                          const SizedBox(width: 6),
                          Text(
                            news.date,
                            style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.w500),
                          ),
                          const SizedBox(width: 20),
                          const Icon(Icons.edit_note, size: 18, color: Colors.blueAccent),
                          const Text(" Editor's Pick", style: TextStyle(color: Colors.grey)),
                        ],
                      ),

                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 20),
                        child: Divider(thickness: 1.2),
                      ),

                      // 4. Tóm tắt nội dung (Đã sửa lỗi Border)
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(12),
                          border: const Border(
                            left: BorderSide(color: Colors.blueAccent, width: 4),
                          ),
                        ),
                        child: Text(
                          news.description,
                          style: const TextStyle(
                            fontSize: 17,
                            fontStyle: FontStyle.italic,
                            color: Colors.black87,
                            height: 1.4,
                          ),
                        ),
                      ),

                      const SizedBox(height: 25),

                      // 5. Nội dung chính (Đã sửa lỗi màu blackDE)
                      Text(
                        news.content,
                        style: const TextStyle(
                          fontSize: 18,
                          height: 1.8,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Nút FloatingActionButton
          floatingActionButton: FloatingActionButton.extended(
            backgroundColor: isFav ? Colors.redAccent : Colors.blueAccent,
            onPressed: () {
              newsProv.toggleFavorite(news.id);
              _showSnippet(context, isFav);
            },
            icon: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: Colors.white,
            ),
            label: Text(
              isFav ? "Đã thích" : "Yêu thích",
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
        );
      },
    );
  }

  // Hàm hiển thị thông báo nhanh
  void _showSnippet(BuildContext context, bool isCurrentlyFav) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(!isCurrentlyFav ? "Đã thêm vào yêu thích!" : "Đã xóa khỏi danh sách yêu thích"),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(milliseconds: 1500),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        backgroundColor: !isCurrentlyFav ? Colors.redAccent : Colors.black87,
      ),
    );
  }
}