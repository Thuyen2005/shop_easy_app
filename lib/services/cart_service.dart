import 'package:flutter/material.dart';

// Service quan ly gio hang
class CartService {
  static final CartService instance = CartService._();
  CartService._();

  // Danh sach gio hang ban dau rong
  final ValueNotifier<List<Map<String, dynamic>>> items = ValueNotifier([]);

  int get totalCount {
    return items.value.fold<int>(0, (sum, item) => sum + (item['quantity'] as int));
  }

  int get subtotal {
    return items.value.fold<int>(
      0,
      (sum, item) => sum + (item['price'] as int) * (item['quantity'] as int),
    );
  }

  int get shippingFee {
    if (subtotal == 0 || subtotal >= 500000) return 0;
    return 30000;
  }

  int get total => subtotal + shippingFee;

  void addItem(Map<String, dynamic> product) {
    final current = List<Map<String, dynamic>>.from(items.value);
    final String name = product['name'] as String;
    final int index = current.indexWhere((e) => e['name'] == name);

    if (index != -1) {
      current[index] = {
        ...current[index],
        'quantity': (current[index]['quantity'] as int) + 1,
      };
    } else {
      int priceInt = 500000;
      if (product['price'] is int) {
        priceInt = product['price'];
      } else if (product['price'] is String) {
        final cleanStr = (product['price'] as String).replaceAll(RegExp(r'[^\d]'), '');
        priceInt = int.tryParse(cleanStr) ?? 500000;
      }

      String imageUrl = 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=500';
      if (product['images'] != null && (product['images'] as List).isNotEmpty) {
        imageUrl = product['images'][0];
      } else if (product['image'] != null) {
        imageUrl = product['image'];
      }

      current.add({
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
        'name': name,
        'image': imageUrl,
        'price': priceInt,
        'quantity': 1,
      });
    }
    items.value = current;
  }

  void updateQuantity(int index, int delta) {
    final current = List<Map<String, dynamic>>.from(items.value);
    if (index < 0 || index >= current.length) return;
    final newQty = (current[index]['quantity'] as int) + delta;
    if (newQty <= 0) {
      current.removeAt(index);
    } else {
      current[index] = {
        ...current[index],
        'quantity': newQty,
      };
    }
    items.value = current;
  }

  void removeItem(int index) {
    final current = List<Map<String, dynamic>>.from(items.value);
    if (index >= 0 && index < current.length) {
      current.removeAt(index);
      items.value = current;
    }
  }

  void insertItem(int index, Map<String, dynamic> item) {
    final current = List<Map<String, dynamic>>.from(items.value);
    current.insert(index, item);
    items.value = current;
  }

  void clear() {
    items.value = [];
  }
}
