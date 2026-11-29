import 'package:flutter/material.dart';

// Service quan ly da ngon ngu (Tieng Viet / English)
class LanguageService {
  static final LanguageService instance = LanguageService._();
  LanguageService._();

  // Bien luu ma ngon ngu hien tai: 'vi' (Tieng Viet) hoac 'en' (English)
  final ValueNotifier<String> currentLanguage = ValueNotifier('vi');

  // Kiem tra co phai tieng Anh khong
  bool get isEnglish => currentLanguage.value == 'en';

  // Lay ten ngon ngu hien thi
  String get languageName => isEnglish ? 'English' : 'Tiếng Việt';

  // Ham doi ngon ngu
  void setLanguage(String code) {
    if (code == 'en' || code == 'English') {
      currentLanguage.value = 'en';
    } else {
      currentLanguage.value = 'vi';
    }
  }

  // Tu dien song ngu
  final Map<String, Map<String, String>> _translations = {
    // Navigation
    'nav_home': {'vi': 'Trang chủ', 'en': 'Home'},
    'nav_cart': {'vi': 'Giỏ hàng', 'en': 'Cart'},
    'nav_settings': {'vi': 'Cài đặt', 'en': 'Settings'},

    // Trang chu (Product List)
    'search_hint': {'vi': 'Tìm sản phẩm theo tên...', 'en': 'Search products by name...'},
    'search_tooltip': {'vi': 'Tìm kiếm', 'en': 'Search'},
    'cart_tooltip': {'vi': 'Giỏ hàng', 'en': 'Cart'},
    'all_categories': {'vi': 'Tất cả', 'en': 'All'},
    'loading_products': {'vi': 'Đang tải danh sách sản phẩm...', 'en': 'Loading products...'},
    'no_products_found': {'vi': 'Không tìm thấy sản phẩm phù hợp', 'en': 'No matching products found'},
    'view_all_products': {'vi': 'Xem tất cả sản phẩm', 'en': 'View all products'},

    // The san pham (Product Card)
    'add_to_cart': {'vi': 'Thêm vào giỏ', 'en': 'Add to Cart'},
    'added_to_cart': {'vi': 'Đã thêm vào giỏ hàng!', 'en': 'Added to cart!'},
    'liked': {'vi': 'Đã thích', 'en': 'Added to favorites'},
    'unliked': {'vi': 'Đã bỏ thích', 'en': 'Removed from favorites'},

    // Chi tiet san pham (Product Detail)
    'product_detail': {'vi': 'Chi tiết sản phẩm', 'en': 'Product Details'},
    'reviews_count': {'vi': 'đánh giá', 'en': 'reviews'},
    'discount': {'vi': 'Giảm', 'en': 'Off'},
    'product_description': {'vi': 'Mô tả sản phẩm', 'en': 'Product Description'},
    'see_more': {'vi': 'Xem thêm ▼', 'en': 'See more ▼'},
    'see_less': {'vi': 'Thu gọn ▲', 'en': 'See less ▲'},
    'buy_now': {'vi': 'Mua ngay', 'en': 'Buy Now'},
    'product_not_found': {'vi': 'Không tìm thấy thông tin sản phẩm', 'en': 'Product information not found'},

    // Gio hang (Cart)
    'cart_title': {'vi': 'Giỏ hàng', 'en': 'Cart'},
    'empty_cart': {'vi': 'Giỏ hàng của bạn đang trống', 'en': 'Your cart is empty'},
    'continue_shopping': {'vi': 'Tiếp tục mua sắm', 'en': 'Continue Shopping'},
    'subtotal': {'vi': 'Tạm tính', 'en': 'Subtotal'},
    'shipping_fee': {'vi': 'Phí vận chuyển', 'en': 'Shipping Fee'},
    'free_shipping': {'vi': 'Miễn phí', 'en': 'Free'},
    'total': {'vi': 'Tổng cộng', 'en': 'Total'},
    'checkout': {'vi': 'Thanh toán', 'en': 'Checkout'},
    'confirm_order': {'vi': 'Xác nhận đặt hàng', 'en': 'Confirm Order'},
    'confirm_order_msg': {'vi': 'Bạn có chắc chắn muốn tiến hành đặt đơn hàng này?', 'en': 'Are you sure you want to place this order?'},
    'cancel': {'vi': 'Hủy', 'en': 'Cancel'},
    'confirm': {'vi': 'Xác nhận', 'en': 'Confirm'},
    'order_success': {'vi': '🎉 Đặt hàng thành công! Đơn hàng đang được xử lý.', 'en': '🎉 Order placed successfully! Processing your order.'},
    'removed_from_cart': {'vi': 'Đã xóa khỏi giỏ hàng', 'en': 'Removed from cart'},
    'undo': {'vi': 'HOÀN TÁC', 'en': 'UNDO'},

    // Cai dat (Settings)
    'account_section': {'vi': 'TÀI KHOẢN', 'en': 'ACCOUNT'},
    'profile': {'vi': 'Hồ sơ cá nhân (Profile)', 'en': 'My Profile'},
    'notifications': {'vi': 'Nhận thông báo', 'en': 'Notifications'},
    'notifications_on': {'vi': 'Đã bật nhận thông báo', 'en': 'Notifications enabled'},
    'notifications_off': {'vi': 'Đã tắt thông báo', 'en': 'Notifications disabled'},
    'dark_mode': {'vi': 'Chế độ tối (Dark Mode)', 'en': 'Dark Mode'},
    'remember_login': {'vi': 'Nhớ đăng nhập', 'en': 'Remember Login'},
    'seller_section': {'vi': 'KÊNH NGƯỜI BÁN', 'en': 'SELLER CHANNEL'},
    'dashboard': {'vi': 'Quản lý cửa hàng / Bảng điều khiển (Dashboard)', 'en': 'Store Management / Dashboard'},
    'dashboard_sub': {'vi': 'Thống kê đơn hàng, doanh thu & tình trạng giao hàng', 'en': 'Order statistics, revenue & delivery status'},
    'app_section': {'vi': 'ỨNG DỤNG', 'en': 'APPLICATION'},
    'language': {'vi': 'Ngôn ngữ', 'en': 'Language'},
    'choose_language': {'vi': 'Chọn ngôn ngữ', 'en': 'Select Language'},
    'font_size': {'vi': 'Cỡ chữ', 'en': 'Font Size'},
    'choose_font_size': {'vi': 'Chọn cỡ chữ ứng dụng', 'en': 'Select Application Font Size'},
    'font_small': {'vi': 'Nhỏ (85%)', 'en': 'Small (85%)'},
    'font_medium': {'vi': 'Vừa (100% - Mặc định)', 'en': 'Medium (100% - Default)'},
    'font_large': {'vi': 'Lớn (120%)', 'en': 'Large (120%)'},
    'font_changed': {'vi': 'Đã đổi cỡ chữ sang: ', 'en': 'Font size changed to: '},
    'about_app': {'vi': 'Về ứng dụng', 'en': 'About App'},
    'about_desc': {
      'vi': 'Ứng dụng mua sắm trực tuyến ShopEasy hỗ trợ chế độ tối, đa ngôn ngữ, phóng to/thu nhỏ cỡ chữ, giỏ hàng tương tác và bảng điều khiển quản trị Dashboard.',
      'en': 'ShopEasy online shopping app supports dark mode, multi-language, text resizing, interactive shopping cart, and store dashboard.'
    },
    'version': {'vi': 'Phiên bản 1.0.0', 'en': 'Version 1.0.0'},
    'close': {'vi': 'Đóng', 'en': 'Close'},
    'logout': {'vi': 'Đăng xuất', 'en': 'Log out'},
    'logout_confirm': {'vi': 'Bạn có chắc chắn muốn đăng xuất tài khoản?', 'en': 'Are you sure you want to log out?'},
    'logout_success': {'vi': 'Đã đăng xuất thành công!', 'en': 'Logged out successfully!'},

    // Ho so ca nhan (Profile)
    'profile_title': {'vi': 'Hồ sơ cá nhân', 'en': 'Profile'},
    'loading_profile': {'vi': 'Đang tải thông tin hồ sơ...', 'en': 'Loading profile...'},
    'load_profile_error': {'vi': 'Không thể tải dữ liệu từ máy chủ', 'en': 'Cannot load data from server'},
    'check_connection': {'vi': 'Vui lòng kiểm tra lại kết nối mạng và thử lại.', 'en': 'Please check your connection and try again.'},
    'retry': {'vi': 'Thử lại', 'en': 'Retry'},
    'posts': {'vi': 'Bài viết', 'en': 'Posts'},
    'followers': {'vi': 'Người theo dõi', 'en': 'Followers'},
    'following': {'vi': 'Đang theo dõi', 'en': 'Following'},
    'follow': {'vi': 'Theo dõi', 'en': 'Follow'},
    'followed': {'vi': 'Đang theo dõi', 'en': 'Following'},
    'message': {'vi': 'Nhắn tin', 'en': 'Message'},
    'details_info': {'vi': 'Thông tin chi tiết', 'en': 'Details'},
    'phone': {'vi': 'Số điện thoại', 'en': 'Phone Number'},
    'address': {'vi': 'Địa chỉ', 'en': 'Address'},
    'university': {'vi': 'Trường đại học', 'en': 'University'},

    // Dang nhap (Login)
    'login_title': {'vi': 'Đăng nhập', 'en': 'Login'},
    'username': {'vi': 'Tên đăng nhập', 'en': 'Username'},
    'password': {'vi': 'Mật khẩu', 'en': 'Password'},
    'forgot_password': {'vi': 'Quên mật khẩu?', 'en': 'Forgot password?'},
    'register_new': {'vi': 'Đăng ký tài khoản mới', 'en': 'Register new account'},
    'login_btn': {'vi': 'Đăng nhập', 'en': 'Log In'},
  };

  // Ham tra cuu tu dien
  String translate(String key) {
    final lang = currentLanguage.value;
    if (_translations.containsKey(key)) {
      return _translations[key]?[lang] ?? _translations[key]?['vi'] ?? key;
    }
    return key;
  }
}

// Ham tien ich viet tat: tr('nav_home')
String tr(String key) {
  return LanguageService.instance.translate(key);
}
