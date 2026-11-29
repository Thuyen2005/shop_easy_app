import 'package:dio/dio.dart';
import '../models/product.dart';

// Class goi API dung chung cua app
class ApiService {
  // Cau hinh dio va baseUrl cua DummyJSON
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://dummyjson.com',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {
        'Content-Type': 'application/json',
      },
    ),
  );

  // Token xac thuc nguoi dung dang nhap (Bearer Token JWT)
  static String? token;

  // Bien luu thong tin nguoi dung hien tai sau khi dang nhap
  static Map<String, dynamic>? currentUser;

  // Kiem tra nguoi dung da dang nhap hay chua
  static bool get isLoggedIn => token != null;

  // Dang xuat: Xoa sach Token va thong tin nguoi dung
  static void logout() {
    token = null;
    currentUser = null;
  }

  // Lay avatar nguoi dung hien tai (mac dinh lay avatar cua Emily tren DummyJSON)
  static String get currentUserAvatar {
    if (currentUser != null && currentUser!['image'] != null) {
      return currentUser!['image'].toString();
    }
    return 'https://dummyjson.com/icon/emilys/128';
  }

  // Ham goi API login (POST /auth/login) - Buoc 1 & 2: Dang nhap va lay Token
  static Future<Map<String, dynamic>?> login({
    required String username,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        '/auth/login',
        data: {
          'username': username,
          'password': password,
        },
      );

      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;
        
        // Luu Token nhan duoc tu API DummyJSON (accessToken)
        token = (data['accessToken'] ?? data['token'])?.toString();
        currentUser = data;
        return currentUser;
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  // Ham lay ho so nguoi dung dang dang nhap bang Token (GET /auth/me)
  static Future<Map<String, dynamic>?> getMyProfile() async {
    try {
      if (token == null) return null;

      final response = await _dio.get(
        '/auth/me',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );

      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;
        currentUser = data;
        return currentUser;
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  // Ham lay thong tin user tu API (GET /auth/me neu co Token, hoac GET /users/{id})
  static Future<Map<String, dynamic>?> getUserProfile({int? userId}) async {
    try {
      // Neu co token va khong chi dinh userId cu the -> Goi GET /auth/me bang Token
      if (userId == null && token != null) {
        final profile = await getMyProfile();
        if (profile != null) return profile;
      }

      final id = userId ?? currentUser?['id'] ?? 1;
      final response = await _dio.get('/users/$id');
      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;
        currentUser ??= data; // Luu lai user neu chua co
        return data;
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  // Ham lay danh sach san pham (GET /products)
  static Future<List<Product>> getProducts({int limit = 30}) async {
    try {
      final response = await _dio.get(
        '/products',
        queryParameters: {'limit': limit},
      );

      if (response.statusCode == 200) {
        // Lay mang products ben trong json
        final List danhSachJson = response.data['products'];

        // Map tung json sang Product
        final List<Product> products = danhSachJson
            .map((json) => Product.fromJson(json as Map<String, dynamic>))
            .toList();

        return products;
      }
      return [];
    } catch (_) {
      return [];
    }
  }

  // Ham lay chi tiet 1 san pham theo id (GET /products/{id})
  static Future<Product?> getProductDetail(int id) async {
    try {
      final response = await _dio.get('/products/$id');

      if (response.statusCode == 200) {
        return Product.fromJson(response.data as Map<String, dynamic>);
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  // Ham tim kiem san pham theo tu khoa (GET /products/search)
  static Future<List<Product>> searchProducts(String keyword) async {
    try {
      final response = await _dio.get(
        '/products/search',
        queryParameters: {'q': keyword},
      );

      if (response.statusCode == 200) {
        final List danhSachJson = response.data['products'];
        final List<Product> products = danhSachJson
            .map((json) => Product.fromJson(json as Map<String, dynamic>))
            .toList();
        return products;
      }
      return [];
    } catch (_) {
      return [];
    }
  }
}
