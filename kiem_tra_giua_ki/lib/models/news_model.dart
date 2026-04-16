class News {
  final int id;
  final String title;
  final String description; // Tóm tắt
  final String content;     // Nội dung chi tiết
  final String imageUrl;
  final String date;        // Ngày đăng
  bool isFavorite;

  News({
    required this.id,
    required this.title,
    required this.description,
    required this.content,
    required this.imageUrl,
    required this.date,
    this.isFavorite = false,
  });

  // --- PHẦN NÂNG CẤP: Chuyển đổi dữ liệu từ Map/JSON (Nếu cần sau này) ---
  factory News.fromJson(Map<String, dynamic> json) {
    return News(
      id: json['id'],
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      content: json['content'] ?? '',
      imageUrl: json['imageUrl'] ?? 'https://via.placeholder.com/150',
      date: json['date'] ?? '',
      isFavorite: json['isFavorite'] ?? false,
    );
  }

  // --- Tạo bản sao dữ liệu (Giúp xử lý State Management mượt hơn) ---
  News copyWith({bool? isFavorite}) {
    return News(
      id: id,
      title: title,
      description: description,
      content: content,
      imageUrl: imageUrl,
      date: date,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}