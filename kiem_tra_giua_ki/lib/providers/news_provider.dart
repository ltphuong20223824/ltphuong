import 'package:flutter/material.dart';
import '../models/news_model.dart';

class NewsProvider with ChangeNotifier {
  // 1. Danh sách gốc (Dữ liệu nguồn)
  final List<News> _vietnamNews = [
    News(
      id: 1,
      title: "VinFast ra mắt mẫu xe điện bay tại Hà Nội",
      description: "Sự kiện thu hút hàng nghìn chuyên gia công nghệ quốc tế tham dự.",
      content: "Mẫu eVTOL đầu tiên của Việt Nam đã thực hiện chuyến bay thử nghiệm thành công tại khu công nghệ cao Hòa Lạc. Đây là bước tiến lớn giúp giải quyết vấn đề ùn tắc giao thông đô thị trong tương lai gần.",
      imageUrl: "https://picsum.photos/id/101/400/250",
      date: "16/04/2026",
    ),
    News(
      id: 2,
      title: "Việt Nam chính thức phủ sóng 6G tại các đô thị lớn",
      description: "Tốc độ internet nhanh gấp 50 lần so với mạng 5G hiện tại.",
      content: "Bộ Thông tin và Truyền thông vừa công bố hoàn thành lộ trình phủ sóng 6G tại Hà Nội, TP.HCM và Đà Nẵng. Công nghệ này hứa hẹn sẽ thúc đẩy mạnh mẽ các ứng dụng thực tế ảo và phẫu thuật từ xa.",
      imageUrl: "https://picsum.photos/id/160/400/250",
      date: "16/04/2026",
    ),
    News(
      id: 3,
      title: "Cơn sốt 'Cà phê Muối Bạc Hà' càn quét giới trẻ",
      description: "Món đồ uống mới lạ từ Hội An trở thành xu hướng toàn cầu trên mạng xã hội.",
      content: "Không chỉ dừng lại ở Việt Nam, món cà phê muối bạc hà đang được các chuỗi đồ uống lớn tại Seoul và Tokyo đưa vào thực đơn chính thức. Doanh thu từ xuất khẩu hạt cà phê Robusta cũng nhờ đó tăng vọt.",
      imageUrl: "https://picsum.photos/id/425/400/250",
      date: "15/04/2026",
    ),
    News(
      id: 4,
      title: "Chứng khoán Việt Nam vượt mốc 2000 điểm",
      description: "Dòng vốn FDI chảy mạnh vào lĩnh vực bán dẫn đẩy chỉ số VN-Index lập đỉnh lịch sử.",
      content: "Thị trường tài chính bùng nổ khi các tập đoàn chip hàng đầu thế giới khánh thành nhà máy tại Bắc Ninh. Các nhà đầu tư cá nhân đang đổ xô mở tài khoản mới trong bối cảnh lãi suất ngân hàng ổn định.",
      imageUrl: "https://picsum.photos/id/180/400/250",
      date: "15/04/2026",
    ),
    News(
      id: 5,
      title: "Đội tuyển Robot Việt Nam vô địch thế giới",
      description: "Vượt qua các đối thủ mạnh từ Nhật Bản và Mỹ trong trận chung kết kịch tính.",
      content: "Nhóm sinh viên đến từ Đại học Bách Khoa đã chế tạo thành công Robot cứu hộ có khả năng tự vận hành trong môi trường khắc nghiệt, giành giải vàng tuyệt đối tại cuộc thi World Robot Olympiad 2026.",
      imageUrl: "https://picsum.photos/id/201/400/250",
      date: "14/04/2026",
    ),
    News(
      id: 6,
      title: "Hà Nội khánh thành tuyến Metro số 5",
      description: "Kết nối trung tâm thành phố với các khu đô thị vệ tinh chỉ trong 15 phút.",
      content: "Tuyến tàu điện hiện đại nhất Đông Nam Á chính thức đi vào hoạt động, sử dụng 100% năng lượng tái tạo. Người dân sẽ được miễn phí vé trong 30 ngày đầu tiên để trải nghiệm dịch vụ.",
      imageUrl: "https://picsum.photos/id/164/400/250",
      date: "14/04/2026",
    ),
  ];

  List<News> _items = [];
  bool _isLoading = false;

  List<News> get items => _items;
  List<News> get favoriteItems => _vietnamNews.where((n) => n.isFavorite).toList();
  bool get isLoading => _isLoading;

  // ĐÃ SỬA: Thêm tham số isRefresh để khớp với HomeScreen
  Future<void> fetchNews({bool isRefresh = false}) async {
    _isLoading = true;
    if (!isRefresh) {
      _items = []; // Chỉ xóa danh sách khi không phải refresh để UI hiện loading đẹp hơn
    }
    notifyListeners();

    // Giả lập delay mạng
    await Future.delayed(const Duration(milliseconds: 1200));

    _items = List.from(_vietnamNews);
    _isLoading = false;
    notifyListeners();
  }

  // Tìm kiếm tin tức
  void searchNews(String query) {
    if (query.isEmpty) {
      _items = List.from(_vietnamNews);
    } else {
      _items = _vietnamNews
          .where((n) => n.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }

  // Đổi trạng thái yêu thích
  void toggleFavorite(int id) {
    // Cập nhật trong danh sách gốc
    final index = _vietnamNews.indexWhere((n) => n.id == id);
    if (index != -1) {
      _vietnamNews[index].isFavorite = !_vietnamNews[index].isFavorite;

      // ĐÃ SỬA: Cập nhật đồng bộ trong danh sách đang hiển thị (items)
      // để màn hình Home hoặc Search thấy thay đổi ngay lập tức
      final itemIndex = _items.indexWhere((n) => n.id == id);
      if (itemIndex != -1) {
        _items[itemIndex].isFavorite = _vietnamNews[index].isFavorite;
      }

      notifyListeners();
    }
  }
}