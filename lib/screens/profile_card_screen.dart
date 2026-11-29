import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../services/language_service.dart';
import '../constants/app_colors.dart';

// Man hinh ho so ca nhan (Profile) lay du lieu tu DummyJSON
class ProfileCardScreen extends StatefulWidget {
  const ProfileCardScreen({super.key});

  @override
  State<ProfileCardScreen> createState() => _ProfileCardScreenState();
}

class _ProfileCardScreenState extends State<ProfileCardScreen> {
  // Bien trang thai dang tai du lieu tu API
  bool _isLoading = true;

  // Bien trang thai nut theo doi
  bool _isFollowing = false;

  // Map chua toan bo du lieu user lay ve tu DummyJSON
  Map<String, dynamic>? _userData;

  @override
  void initState() {
    super.initState();
    _fetchUserData();
  }

  // Ham goi API DummyJSON de lay thong tin user bang Bearer Token (/auth/me)
  Future<void> _fetchUserData() async {
    setState(() {
      _isLoading = true;
    });

    // 1. Uu tien goi API lay thong tin chinh chu bang Token: GET /auth/me
    Map<String, dynamic>? data = await ApiService.getMyProfile();

    // 2. Neu chua dang nhap hoac khong co Token, goi ham du phong GET /users/1
    data ??= await ApiService.getUserProfile();

    if (!mounted) return;

    setState(() {
      _userData = data;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(tr('profile_title')),
        centerTitle: true,
      ),
      body: _isLoading
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircularProgressIndicator(),
                  const SizedBox(height: 16),
                  Text(
                    tr('loading_profile'),
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            )
          : _userData == null
              ? _buildErrorView()
              : _buildProfileContent(),
    );
  }

  // Giao dien bao loi khi khong lay duoc du lieu tu API
  Widget _buildErrorView() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.cloud_off, size: 70, color: Colors.grey),
            const SizedBox(height: 16),
            Text(
              tr('load_profile_error'),
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              tr('check_connection'),
              style: const TextStyle(color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _fetchUserData,
              icon: const Icon(Icons.refresh),
              label: Text(tr('retry')),
            ),
          ],
        ),
      ),
    );
  }

  // Giao dien the ho so khi da co du lieu tu DummyJSON
  Widget _buildProfileContent() {
    // Lay cac thong tin can thiet tu Map du lieu
    final firstName = _userData?['firstName'] ?? '';
    final lastName = _userData?['lastName'] ?? '';
    final fullName = '$firstName $lastName'.trim();
    final username = _userData?['username'] ?? 'user';
    final avatarUrl = _userData?['image'] ?? 'https://dummyjson.com/icon/emilys/128';
    final age = _userData?['age'] ?? 24;

    // Thong tin cong ty & chuc vu
    final company = _userData?['company'] as Map<String, dynamic>?;
    final jobTitle = company?['title'] ?? 'Thành viên';
    final companyName = company?['name'] ?? 'ShopEasy Member';

    // Thong tin lien lac & dia chi
    final email = _userData?['email'] ?? 'Chưa cập nhật';
    final phone = _userData?['phone'] ?? 'Chưa cập nhật';
    final address = _userData?['address'] as Map<String, dynamic>?;
    final fullAddress = address != null
        ? '${address['address']}, ${address['city']}, ${address['country']}'
        : 'Chưa cập nhật';
    final university = _userData?['university'] ?? 'Chưa cập nhật';

    // Tinh cac so lieu thong ke tuong trung theo tuoi
    final postsCount = '${age * 3}';
    final followersCount = '${(age * 0.4).toStringAsFixed(1)}k';
    final followingCount = '${age * 5}';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            children: [
              // Card chinh chua avatar, ten va nut thao tac
              Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    // Phan anh cover va avatar de chong len nhau
                    Stack(
                      clipBehavior: Clip.none,
                      alignment: Alignment.center,
                      children: [
                        // Anh bia cover voi hieu ung gradient hien dai
                        Container(
                          height: 130,
                          width: double.infinity,
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [AppColors.primary, Color(0xFF115E59), Color(0xFF134E4A)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                        ),

                        // Anh dai dien Avatar tron lay tu DummyJSON
                        Positioned(
                          top: 130 - 45,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Theme.of(context).cardColor,
                            ),
                            child: CircleAvatar(
                              radius: 42,
                              backgroundColor: Colors.blue.shade100,
                              backgroundImage: NetworkImage(avatarUrl),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 52),

                    // Ho va ten day du
                    Text(
                      fullName,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 4),

                    // Username
                    Text(
                      '@$username',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 6),

                    // Chuc danh va cong ty
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '$jobTitle - $companyName',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),
                    const Divider(height: 1, indent: 16, endIndent: 16),

                    // Cac chi so thong ke (Bai viet, Nguoi theo doi, Dang theo doi)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Row(
                        children: [
                          _buildStatItem(tr('posts'), postsCount),
                          _buildStatItem(tr('followers'), followersCount),
                          _buildStatItem(tr('following'), followingCount),
                        ],
                      ),
                    ),

                    const Divider(height: 1, indent: 16, endIndent: 16),
                    const SizedBox(height: 12),

                    // Nut theo doi va nhan tin
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: ElevatedButton.icon(
                              onPressed: () {
                                setState(() {
                                  _isFollowing = !_isFollowing;
                                });
                                ScaffoldMessenger.of(context).clearSnackBars();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      _isFollowing
                                          ? '${tr('followed')} $fullName'
                                          : '${tr('unliked')} $fullName',
                                    ),
                                    duration: const Duration(seconds: 1),
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                              },
                              icon: Icon(
                                _isFollowing ? Icons.check : Icons.person_add,
                                size: 18,
                              ),
                              label: Text(_isFollowing ? tr('followed') : tr('follow')),
                              style: ElevatedButton.styleFrom(
                                backgroundColor:
                                    _isFollowing ? Colors.grey[700] : AppColors.primary,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 12),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            flex: 2,
                            child: OutlinedButton.icon(
                              onPressed: () {
                                ScaffoldMessenger.of(context).clearSnackBars();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Chat with $fullName...'),
                                    duration: const Duration(seconds: 1),
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                              },
                              icon: const Icon(Icons.chat_bubble_outline, size: 18),
                              label: Text(tr('message')),
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 12),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Card thong tin chi tiet ca nhan lay tu DummyJSON
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tr('details_info'),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildInfoRow(Icons.email_outlined, 'Email', email),
                      const Divider(height: 16),
                      _buildInfoRow(Icons.phone_outlined, tr('phone'), phone),
                      const Divider(height: 16),
                      _buildInfoRow(Icons.location_on_outlined, tr('address'), fullAddress),
                      const Divider(height: 16),
                      _buildInfoRow(Icons.school_outlined, tr('university'), university),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget con hien tung muc thong ke
  Widget _buildStatItem(String label, String value) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  // Widget con hien tung dong thong tin chi tiet
  Widget _buildInfoRow(IconData icon, String title, String content) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: Colors.blueGrey),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                content,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
