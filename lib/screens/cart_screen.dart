import 'package:flutter/material.dart';
import 'main_navigation_screen.dart';
import '../services/cart_service.dart';
import '../services/language_service.dart';
import '../constants/app_colors.dart';

// GD 8: Man hinh Gio hang
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  // Dinh dang tien te VND
  String _formatPrice(int amount) {
    return '${amount.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.',
    )} đ';
  }

  // Ham xoa san pham va hien thi SnackBar hoan tac
  void _removeItem(BuildContext context, int index, Map<String, dynamic> item) {
    CartService.instance.removeItem(index);

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${item['name']} - ${tr('removed_from_cart')}'),
        duration: const Duration(seconds: 4),
        behavior: SnackBarBehavior.floating,
        action: SnackBarAction(
          label: tr('undo'),
          textColor: Colors.amber,
          onPressed: () {
            // Hoan tac lai san pham vao dung vi tri cu
            CartService.instance.insertItem(index, item);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<Map<String, dynamic>>>(
      valueListenable: CartService.instance.items,
      builder: (context, cartItems, _) {
        return Scaffold(
          appBar: AppBar(
            title: Text(
              '${tr('cart_title')} (${cartItems.length})',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            backgroundColor: AppColors.primary,
            elevation: 0,
            leading: Navigator.canPop(context)
                ? IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  )
                : null,
          ),
          // 5. Gio rong thi hien man hinh trong co nut "Tiep tuc mua sam"
          body: cartItems.isEmpty
              ? _buildEmptyCart(context)
              : Column(
                  children: [
                    // Danh sach cac san pham trong gio dung ListView.builder
                    Expanded(
                      child: ListView.builder(
                        itemCount: cartItems.length,
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        itemBuilder: (context, index) {
                          final item = cartItems[index];
                          final idKey = item['id'].toString();

                          // 3. Vuot sang trai de xoa nhanh, kem nen do va icon thung rac
                          return Dismissible(
                            key: Key(idKey),
                            direction: DismissDirection.endToStart,
                            background: Container(
                              color: Colors.red.shade600,
                              alignment: Alignment.centerRight,
                              padding: const EdgeInsets.only(right: 24),
                              margin: const EdgeInsets.symmetric(vertical: 4),
                              child: const Icon(
                                Icons.delete_outline,
                                color: Colors.white,
                                size: 28,
                              ),
                            ),
                            onDismissed: (direction) {
                              _removeItem(context, index, item);
                            },
                            child: Card(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 4,
                              ),
                              elevation: 1,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(10),
                                child: Row(
                                  children: [
                                    // 1. Anh nho san pham
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: Image.network(
                                        item['image'] as String,
                                        width: 65,
                                        height: 65,
                                        fit: BoxFit.cover,
                                        errorBuilder: (context, error, stackTrace) =>
                                            Container(
                                          width: 65,
                                          height: 65,
                                          color: Colors.grey[300],
                                          child: const Icon(Icons.image_not_supported),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),

                                    // 1. Ten san pham 2 dong va don gia
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            item['name'] as String,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 13,
                                            ),
                                          ),
                                          const SizedBox(height: 6),
                                          Text(
                                            _formatPrice(item['price'] as int),
                                            style: const TextStyle(
                                              color: Color(0xFFE65100),
                                              fontWeight: FontWeight.bold,
                                              fontSize: 13,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    // 1 & 2. Bo chon so luong tang giam duoc
                                    Container(
                                      decoration: BoxDecoration(
                                        color: Colors.grey.withValues(alpha: 0.12),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Row(
                                        children: [
                                          IconButton(
                                            icon: const Icon(Icons.remove, size: 16),
                                            onPressed: () {
                                              // Ve 0 thi xoa san pham khoi gio
                                              if ((item['quantity'] as int) <= 1) {
                                                _removeItem(context, index, item);
                                              } else {
                                                CartService.instance.updateQuantity(index, -1);
                                              }
                                            },
                                            constraints: const BoxConstraints(
                                              minWidth: 32,
                                              minHeight: 32,
                                            ),
                                            padding: EdgeInsets.zero,
                                          ),
                                          Text(
                                            '${item['quantity']}',
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 14,
                                            ),
                                          ),
                                          IconButton(
                                            icon: const Icon(Icons.add, size: 16),
                                            onPressed: () {
                                              CartService.instance.updateQuantity(index, 1);
                                            },
                                            constraints: const BoxConstraints(
                                              minWidth: 32,
                                              minHeight: 32,
                                            ),
                                            padding: EdgeInsets.zero,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    // 4. Bang tinh tien tu cap nhat
                    _buildSummarySection(context),
                  ],
                ),
        );
      },
    );
  }

  // Giao dien khi gio hang trong
  Widget _buildEmptyCart(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_bag_outlined,
            size: 90,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            tr('empty_cart'),
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              // Neu mo tu AppBar thi quay ve lai trang chu
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              } else {
                // Neu dang o tab Gio hang o thanh dieu huong duoi thi chuyen ve tab Trang chu
                MainNavigationScreen.switchToTab(context, 0);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 12,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              tr('continue_shopping'),
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Bang tinh tien: Tam tinh, Phi van chuyen, Tong cong dung Spacer va Divider
  Widget _buildSummarySection(BuildContext context) {
    final subtotal = CartService.instance.subtotal;
    final shippingFee = CartService.instance.shippingFee;
    final total = CartService.instance.total;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Dong Tam tinh
          Row(
            children: [
              Text(
                tr('subtotal'),
                style: const TextStyle(color: Colors.grey, fontSize: 14),
              ),
              const Spacer(),
              Text(
                _formatPrice(subtotal),
                style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Dong Phi van chuyen: don tu 500.000 d thi mien phi
          Row(
            children: [
              Text(
                tr('shipping_fee'),
                style: const TextStyle(color: Colors.grey, fontSize: 14),
              ),
              const Spacer(),
              Text(
                shippingFee == 0 ? tr('free_shipping') : _formatPrice(shippingFee),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: shippingFee == 0 ? Colors.green : Colors.black87,
                ),
              ),
            ],
          ),

          // Duong phan cach Divider
          const Divider(height: 24),

          // Dong Tong cong
          Row(
            children: [
              Text(
                tr('total'),
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              Text(
                _formatPrice(total),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFE65100),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Nut Thanh toan
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: Text(tr('confirm_order')),
                    content: Text(
                      '${tr('total')}: ${_formatPrice(total)}\n${tr('confirm_order_msg')}',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx),
                        child: Text(tr('cancel')),
                      ),
                      FilledButton(
                        onPressed: () {
                          CartService.instance.clear();
                          Navigator.pop(ctx);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(tr('order_success')),
                              backgroundColor: Colors.green,
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        },
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.primary,
                        ),
                        child: Text(tr('confirm')),
                      ),
                    ],
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(
                tr('checkout'),
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
