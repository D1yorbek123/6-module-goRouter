import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/api_service.dart';

/// Bosh sahifadagi mahsulotlar (product api) uchun provider.
///
/// Platzi Store darsidagi `HomeProvider` mantiqini takrorlaydi:
///  - `fetchProduct` — pagination uchun ma'lumot olib keluvchi method
///  - `loadMore`     — infinite scrolling (skroll pastga tushganda keyingi qism)
///  - `onRefresh`    — Pull to Refresh
///  - `searchProducts` — search funksionalligi
class HomeProvider extends ChangeNotifier {
  HomeProvider({ApiService? apiService})
      : _api = apiService ?? ApiService();

  final ApiService _api;

  /// Har bir "sahifa"da qo'shiladigan mahsulotlar soni.
  static const int _pageSize = 6;

  List<Product> _products = [];
  List<Product> _searchPool = [];
  bool _isLoading = false;
  bool _isLoadingMore = false;
  bool _hasMore = true;
  String? _error;
  String? _selectedCategory; // null => barcha mahsulotlar (paginatsiya bilan)
  int _limit = _pageSize;

  List<Product> get products => _products;
  bool get isLoading => _isLoading;
  bool get isLoadingMore => _isLoadingMore;
  bool get hasMore => _hasMore;
  String? get error => _error;
  String? get selectedCategory => _selectedCategory;

  /// Dastlabki (yoki qayta) yuklash. Tanlangan kategoriyaga qarab
  /// barcha mahsulotlarni (paginatsiya bilan) yoki kategoriya mahsulotlarini
  /// olib keladi.
  Future<void> fetchProduct() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      if (_selectedCategory == null) {
        _limit = _pageSize;
        final result = await _api.fetchProducts(limit: _limit);
        _products = result;
        _hasMore = result.length >= _limit;
      } else {
        final result =
            await _api.fetchProductsByCategory(_selectedCategory!);
        _products = result;
        _hasMore = false; // kategoriya ko'rinishida paginatsiya bo'lmaydi
      }
    } catch (e) {
      _error = e.toString();
      _products = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Infinite scrolling: foydalanuvchi pastga skroll qilganda keyingi qism.
  Future<void> loadMore() async {
    if (_isLoading || _isLoadingMore || !_hasMore || _selectedCategory != null) {
      return;
    }
    _isLoadingMore = true;
    notifyListeners();
    try {
      final previousLength = _products.length;
      _limit += _pageSize;
      final result = await _api.fetchProducts(limit: _limit);
      _products = result;
      // Yangi element qo'shilmasa yoki so'ralgandan kam kelsa — oxiriga yetdik.
      _hasMore = result.length >= _limit && result.length > previousLength;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoadingMore = false;
      notifyListeners();
    }
  }

  /// Pull to Refresh — ma'lumotlarni qaytadan yuklaydi.
  Future<void> onRefresh() async {
    _limit = _pageSize;
    _searchPool = [];
    await fetchProduct();
  }

  /// Kategoriya tanlanganda mahsulotlarni filtrlab qayta yuklaydi.
  /// [category] `null` bo'lsa — barcha mahsulotlar ko'rsatiladi.
  Future<void> selectCategory(String? category) async {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    _limit = _pageSize;
    _hasMore = true;
    await fetchProduct();
  }

  /// Search — fakestoreapi'da qidiruv endpoint'i yo'q, shu bois barcha
  /// mahsulotlarni bir marta yuklab, nom bo'yicha lokal filtrlaymiz.
  Future<List<Product>> searchProducts(String query) async {
    if (_searchPool.isEmpty) {
      _searchPool = await _api.fetchProducts();
    }
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return _searchPool;
    return _searchPool
        .where((p) => p.name.toLowerCase().contains(q))
        .toList();
  }
}
