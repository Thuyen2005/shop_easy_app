import 'package:flutter/material.dart';
import 'cart_screen.dart';
import 'profile_card_screen.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import '../services/api_service.dart';
import '../services/language_service.dart';
import '../constants/app_colors.dart';

// Man hinh danh sach san pham (trang chu)
class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  int _selectedChipIndex = 0;
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  // Danh muc san pham
  final List<String> _categories = [
    'Tất cả',
    'beauty',
    'fragrances',
    'furniture',
    'groceries',
  ];

  // Danh sach san pham lay tu API
  List<Product> _allProducts = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProductsFromApi();
    _loadCurrentUser();
  }

  // Lay thong tin user hien tai de hien avatar
  Future<void> _loadCurrentUser() async {
    if (ApiService.currentUser == null) {
      await ApiService.getUserProfile();
      if (mounted) setState(() {});
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  // Goi api lay san pham
  Future<void> _loadProductsFromApi() async {
    setState(() {
      _isLoading = true;
    });

    final data = await ApiService.getProducts(limit: 50);

    if (!mounted) return;
    setState(() {
      _allProducts = data;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Loc san pham theo danh muc va tu khoa tim kiem
    final filtered = _allProducts.where((product) {
      final matchesCategory = _selectedChipIndex == 0 ||
          product.category.toLowerCase() == _categories[_selectedChipIndex].toLowerCase();
      final matchesSearch = product.title
          .toLowerCase()
          .contains(_searchController.text.toLowerCase().trim());
      return matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'ShopEasy',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        actions: [
          // 1. Icon tim kiem ke ben
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            tooltip: tr('search_tooltip'),
            onPressed: () {
              _searchFocusNode.requestFocus();
            },
          ),

          // 2. Icon gio hang ke ben
          IconButton(
            icon: const Icon(Icons.shopping_bag_outlined, color: Colors.white),
            tooltip: tr('cart_tooltip'),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CartScreen(),
                ),
              );
            },
          ),

          // 3. Icon avatar cua user dang dang nhap de vao trang profile
          Padding(
            padding: const EdgeInsets.only(right: 12, left: 4),
            child: Center(
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProfileCardScreen(),
                    ),
                  ).then((_) {
                    // Cap nhat lai avatar neu co thay doi sau khi tro ve
                    if (mounted) setState(() {});
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(1.2),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white70,
                  ),
                  child: CircleAvatar(
                    radius: 13,
                    backgroundColor: Colors.white24,
                    backgroundImage: NetworkImage(ApiService.currentUserAvatar),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Khung search san pham
          Container(
            color: AppColors.primary,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: TextField(
              controller: _searchController,
              focusNode: _searchFocusNode,
              onChanged: (_) => setState(() {}),
              style: const TextStyle(color: Colors.black87),
              decoration: InputDecoration(
                hintText: tr('search_hint'),
                hintStyle: TextStyle(color: Colors.grey.shade500),
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, color: Colors.grey),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {});
                        },
                      )
                    : null,
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // Thanh cuon chon danh muc
          Container(
            color: Theme.of(context).cardColor,
            padding: const EdgeInsets.symmetric(
              vertical: 8,
              horizontal: 12,
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(_categories.length, (index) {
                  final isSelected = _selectedChipIndex == index;

                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(
                        _categories[index] == 'Tất cả'
                            ? tr('all_categories')
                            : _categories[index].toUpperCase(),
                      ),
                      selected: isSelected,
                      selectedColor: AppColors.primary,
                      checkmarkColor: Colors.white,
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.white : Colors.black87,
                        fontWeight: isSelected
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                      onSelected: (selected) {
                        setState(() {
                          _selectedChipIndex = index;
                        });
                      },
                    ),
                  );
                }),
              ),
            ),
          ),

          // Luoi hien thi san pham
          Expanded(
            child: _isLoading
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const CircularProgressIndicator(),
                        const SizedBox(height: 12),
                        Text(tr('loading_products')),
                      ],
                    ),
                  )
                : filtered.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.search_off,
                              size: 70,
                              color: Colors.grey.shade400,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              tr('no_products_found'),
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey.shade600,
                              ),
                            ),
                            const SizedBox(height: 6),
                            TextButton(
                              onPressed: () {
                                _searchController.clear();
                                setState(() {
                                  _selectedChipIndex = 0;
                                });
                              },
                              child: Text(tr('view_all_products')),
                            ),
                          ],
                        ),
                      )
                    : RefreshIndicator(
                        onRefresh: _loadProductsFromApi,
                        child: GridView.builder(
                          padding: const EdgeInsets.all(12),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.58,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                          ),
                          itemCount: filtered.length,
                          itemBuilder: (context, index) {
                            return ProductCard(
                              product: filtered[index],
                            );
                          },
                        ),
                      ),
          ),
        ],
      ),
    );
  }
}
