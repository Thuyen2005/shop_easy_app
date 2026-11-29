import 'package:flutter/material.dart';
import '../services/theme_service.dart';
import '../services/language_service.dart';
import '../services/api_service.dart';
import '../constants/app_colors.dart';
import 'profile_card_screen.dart';
import 'dashboard_screen.dart';
import 'login_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _rememberLogin = true;

  void _showLanguageDialog() {
    showDialog(
      context: context,
      builder: (ctx) {
        final isEn = LanguageService.instance.isEnglish;
        return SimpleDialog(
          title: Text(tr('choose_language')),
          children: [
            SimpleDialogOption(
              onPressed: () {
                LanguageService.instance.setLanguage('vi');
                setState(() {});
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Đã chuyển sang Tiếng Việt'),
                    duration: Duration(seconds: 1),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              child: Row(
                children: [
                  const Text('Tiếng Việt', style: TextStyle(fontSize: 15)),
                  if (!isEn) ...[
                    const Spacer(),
                    const Icon(Icons.check, color: Colors.blue, size: 18),
                  ],
                ],
              ),
            ),
            SimpleDialogOption(
              onPressed: () {
                LanguageService.instance.setLanguage('en');
                setState(() {});
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Switched to English'),
                    duration: Duration(seconds: 1),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              child: Row(
                children: [
                  const Text('English', style: TextStyle(fontSize: 15)),
                  if (isEn) ...[
                    const Spacer(),
                    const Icon(Icons.check, color: Colors.blue, size: 18),
                  ],
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  void _showFontSizeDialog() {
    showDialog(
      context: context,
      builder: (ctx) {
        return SimpleDialog(
          title: Text(tr('choose_font_size')),
          children: [
            SimpleDialogOption(
              onPressed: () {
                ThemeService.instance.setFontSize('Nhỏ');
                setState(() {});
                Navigator.pop(ctx);
                _showFontSizeSnackBar(tr('font_small'));
              },
              child: Row(
                children: [
                  const Icon(Icons.text_fields, size: 18),
                  const SizedBox(width: 12),
                  Text(tr('font_small')),
                ],
              ),
            ),
            SimpleDialogOption(
              onPressed: () {
                ThemeService.instance.setFontSize('Vừa');
                setState(() {});
                Navigator.pop(ctx);
                _showFontSizeSnackBar(tr('font_medium'));
              },
              child: Row(
                children: [
                  const Icon(Icons.text_fields, size: 22),
                  const SizedBox(width: 12),
                  Text(tr('font_medium')),
                ],
              ),
            ),
            SimpleDialogOption(
              onPressed: () {
                ThemeService.instance.setFontSize('Lớn');
                setState(() {});
                Navigator.pop(ctx);
                _showFontSizeSnackBar(tr('font_large'));
              },
              child: Row(
                children: [
                  const Icon(Icons.text_fields, size: 26),
                  const SizedBox(width: 12),
                  Text(tr('font_large')),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  void _showFontSizeSnackBar(String size) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${tr('font_changed')}$size'),
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(tr('logout')),
        content: Text(tr('logout_confirm')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(tr('cancel')),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(ctx); // Đóng hộp thoại
              // Xóa sạch Token và thông tin phiên làm việc
              ApiService.logout();
              // Chuyen ngay ve man hinh dang nhap va xoa het lich su trang cu
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
                (route) => false,
              );
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(tr('logout_success')),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            child: Text(tr('logout')),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = ThemeService.instance.isDarkMode;
    final currentFontSize = ThemeService.instance.fontSizeLabel.value;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          tr('nav_settings'),
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: AppColors.primary,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 16),
        children: [
          // ==================== TÀI KHOẢN ====================
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              tr('account_section'),
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),

          _buildListItem(
            icon: Icons.person_outline,
            title: tr('profile'),
            trailing: const Icon(
              Icons.chevron_right,
              color: Colors.grey,
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProfileCardScreen(),
                ),
              );
            },
          ),

          const Divider(height: 1, indent: 64),

          _buildSwitchItem(
            icon: Icons.notifications_outlined,
            title: tr('notifications'),
            value: _notificationsEnabled,
            onChanged: (val) {
              setState(() {
                _notificationsEnabled = val;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(val ? tr('notifications_on') : tr('notifications_off')),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
          ),

          const Divider(height: 1, indent: 64),

          _buildSwitchItem(
            icon: Icons.dark_mode_outlined,
            title: tr('dark_mode'),
            value: isDark,
            onChanged: (val) {
              ThemeService.instance.toggleTheme(val);
              setState(() {});
            },
          ),

          const Divider(height: 1, indent: 64),

          _buildSwitchItem(
            icon: Icons.lock_outline,
            title: tr('remember_login'),
            value: _rememberLogin,
            onChanged: (val) {
              setState(() {
                _rememberLogin = val;
              });
            },
          ),

          const SizedBox(height: 24),

          // ==================== QUẢN LÝ CỬA HÀNG ====================
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              tr('seller_section'),
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),

          _buildListItem(
            icon: Icons.dashboard_customize_outlined,
            title: tr('dashboard'),
            subtitle: tr('dashboard_sub'),
            trailing: const Icon(
              Icons.chevron_right,
              color: Colors.grey,
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const DashboardScreen(),
                ),
              );
            },
          ),

          const SizedBox(height: 24),

          // ==================== ỨNG DỤNG ====================
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              tr('app_section'),
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),

          _buildListItem(
            icon: Icons.language,
            title: tr('language'),
            subtitle: LanguageService.instance.languageName,
            trailing: const Icon(Icons.chevron_right, color: Colors.grey),
            onTap: _showLanguageDialog,
          ),

          const Divider(height: 1, indent: 64),

          _buildListItem(
            icon: Icons.format_size,
            title: tr('font_size'),
            subtitle: currentFontSize,
            trailing: const Icon(Icons.chevron_right, color: Colors.grey),
            onTap: _showFontSizeDialog,
          ),

          const Divider(height: 1, indent: 64),

          _buildListItem(
            icon: Icons.info_outline,
            title: tr('about_app'),
            trailing: const Icon(Icons.chevron_right, color: Colors.grey),
            onTap: () {
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  title: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.info_outline,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'ShopEasy',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Phiên bản 1.0.0',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  content: Text(
                    tr('about_desc'),
                    style: const TextStyle(fontSize: 14, height: 1.5),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: Text(
                        tr('close'),
                        style: const TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),

          const SizedBox(height: 36),

          // NÚT ĐĂNG XUẤT
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: OutlinedButton(
              onPressed: _showLogoutDialog,
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                side: const BorderSide(
                  color: AppColors.primary,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                tr('logout'),
                style: const TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildListItem({
    IconData? icon,
    required String title,
    String? subtitle,
    required Widget trailing,
    VoidCallback? onTap,
  }) {
    return Container(
      color: Theme.of(context).cardColor,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.grey.withValues(alpha: 0.2),
          child: icon != null
              ? Icon(icon, size: 20)
              : null,
        ),
        title: Text(title, style: const TextStyle(fontSize: 15)),
        subtitle: subtitle != null
            ? Text(
                subtitle,
                style: const TextStyle(
                  color: Colors.blue,
                  fontSize: 13,
                ),
              )
            : null,
        trailing: trailing,
        onTap: onTap,
      ),
    );
  }

  Widget _buildSwitchItem({
    IconData? icon,
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      color: Theme.of(context).cardColor,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.grey.withValues(alpha: 0.2),
          child: icon != null
              ? Icon(icon, size: 20)
              : null,
        ),
        title: Text(title, style: const TextStyle(fontSize: 15)),
        trailing: Switch(
          value: value,
          onChanged: onChanged,
          activeThumbColor: Colors.white,
          activeTrackColor: AppColors.primary,
        ),
      ),
    );
  }
}
