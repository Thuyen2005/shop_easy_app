import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// MÀN HÌNH TỔNG QUAN 

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dữ liệu 4 ô thống kê
    final List<Map<String, dynamic>> stats = [
      {
        'title': 'Đơn hàng',
        'value': '1.250',
        'icon': Icons.shopping_bag_outlined,
      },
      {
        'title': 'Doanh thu',
        'value': '45.8M',
        'icon': Icons.attach_money,
      },
      {
        'title': 'Khách hàng',
        'value': '320',
        'icon': Icons.people_outline,
      },
      {
        'title': 'Tồn kho',
        'value': '48',
        'icon': Icons.inventory_2_outlined,
      },
    ];

    // Dữ liệu đơn hàng gần đây với nhãn trạng thái màu khác nhau
    final List<Map<String, dynamic>> recentOrders = [
      {
        'id': 'DH-1029',
        'customer': 'Nguyễn Văn An',
        'time': '10 phút trước',
        'total': '450.000 đ',
        'status': 'Hoàn thành',
        'textColor': const Color(0xFF2E7D32), // Xanh lá đậm
        'bgColor': const Color(0xFFE8F5E9),   // Xanh lá nhạt
      },
      {
        'id': 'DH-1028',
        'customer': 'Trần Thị Mai',
        'time': '35 phút trước',
        'total': '1.250.000 đ',
        'status': 'Đang giao',
        'textColor': AppColors.primary, // Xanh co vit dam
        'bgColor': const Color(0xFFCCFBF1),   // Xanh co vit nhat
      },
      {
        'id': 'DH-1027',
        'customer': 'Lê Hoàng Long',
        'time': '2 giờ trước',
        'total': '890.000 đ',
        'status': 'Chờ xử lý',
        'textColor': const Color(0xFFE65100), // Cam đậm
        'bgColor': const Color(0xFFFFF3E0),   // Cam nhạt
      },
      {
        'id': 'DH-1026',
        'customer': 'Phạm Thu Trang',
        'time': 'Hôm qua, 18:30',
        'total': '320.000 đ',
        'status': 'Đã hủy',
        'textColor': const Color(0xFFC62828), // Đỏ đậm
        'bgColor': const Color(0xFFFFEBEE),   // Đỏ nhạt
      },
      {
        'id': 'DH-1025',
        'customer': 'Vũ Đức Thịnh',
        'time': 'Hôm qua, 14:15',
        'total': '2.100.000 đ',
        'status': 'Hoàn thành',
        'textColor': const Color(0xFF2E7D32),
        'bgColor': const Color(0xFFE8F5E9),
      },
    ];

    return Scaffold(
      // Toàn màn hình cuộn được bằng một CustomScrollView
      body: CustomScrollView(
        slivers: [
          // AppBar Tổng quan
          SliverAppBar(
            pinned: true,
            backgroundColor: AppColors.primary, // Xanh co vit chu dao
            foregroundColor: Colors.white,
            elevation: 2,
            centerTitle: false,
            title: Text(
              'Tổng quan',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ),

          // YÊU CẦU 1 & 2: 4 ô số liệu xếp lưới, tự chuyển từ 2 cột sang 4 cột khi > 600dp
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            sliver: SliverToBoxAdapter(
              // DÙNG WIDGET LayoutBuilder & MediaQuery
              child: LayoutBuilder(
                builder: (context, constraints) {
                  // Tự động kiểm tra độ rộng màn hình
                  // Đạt yêu cầu khi: Lưới tự đổi từ 2 cột sang 4 cột khi màn hình rộng ra (> 600dp), không cần sửa code ở hai chỗ
                  final bool isWide = constraints.maxWidth > 600;
                  final int crossAxisCount = isWide ? 4 : 2;

                  // DÙNG WIDGET GridView.count
                  // mainAxisExtent: 130 cố định chiều cao thẻ thống kê ở mức 130px.
                  // Giúp thẻ KHÔNG BAO GIỜ bị co lùn gây tràn chữ (overflow) dù màn hình hẹp tới 280px hay xoay ngang.
                  return GridView.count(
                    crossAxisCount: crossAxisCount,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    mainAxisExtent: 130,
                    children: stats.map((stat) {
                      // DÙNG WIDGET Card
                      return Card(
                        elevation: 2,
                        margin: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // 1. Icon tròn xanh dương
                              Container(
                                width: 36,
                                height: 36,
                                decoration: const BoxDecoration(
                                  color: Color(0xFF1976D2),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  stat['icon'] as IconData,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                              // 2. Con số lớn + nhãn
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Text(
                                      stat['value'] as String,
                                      style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    stat['title'] as String,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: Colors.grey.shade600,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
            ),
          ),

          // YÊU CẦU 3: Tiêu đề mục có nút "Xem tất cả" căn phải
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              // DÙNG WIDGET Row & Expanded
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Đơn hàng gần đây',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Xem toàn bộ danh sách đơn hàng'),
                          duration: Duration(seconds: 1),
                        ),
                      );
                    },
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text(
                      'Xem tất cả',
                      style: TextStyle(
                        color: Color(0xFF1976D2),
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // YÊU CẦU 4: Danh sách đơn hàng gần đây, mỗi dòng có nhãn trạng thái màu khác nhau
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final order = recentOrders[index];
                // DÙNG WIDGET Card
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  elevation: 1,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    // DÙNG WIDGET Row
                    child: Row(
                      children: [
                        // Hộp icon/avatar đại diện bên trái theo mockup slide
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: const Color(0xFF1976D2).withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(
                            Icons.receipt_long_outlined,
                            color: Color(0xFF1976D2),
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 12),
                        // Thông tin đơn hàng (DÙNG WIDGET Expanded)
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${order['id']} - ${order['customer']}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${order['time']} • ${order['total']}',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        // Nhãn trạng thái với MÀU SẮC KHÁC NHAU
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: order['bgColor'] as Color,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Text(
                            order['status'] as String,
                            style: TextStyle(
                              color: order['textColor'] as Color,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
              childCount: recentOrders.length,
            ),
          ),

          // Khoảng trống đệm dưới chân trang
          const SliverToBoxAdapter(
            child: SizedBox(height: 24),
          ),
        ],
      ),
    );
  }
}
