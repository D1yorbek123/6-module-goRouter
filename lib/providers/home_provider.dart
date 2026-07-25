import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/api_service.dart';

class HomeProvider extends ChangeNotifier {
  HomeProvider({ApiService? apiService}) : _api = apiService ?? ApiService();

  final ApiService _api;

  static const int _pageSize = 6;

  List<Product> _products = [];
  List<Product> _searchPool = [];
  bool _isLoading = false;
  bool _isLoadingMore = false;
  bool _hasMore = true;
  String? _error;
  String? _selectedCategory;
  int _limit = _pageSize;

  List<Product> get products => _products;
  bool get isLoading => _isLoading;
  bool get isLoadingMore => _isLoadingMore;
  bool get hasMore => _hasMore;
  String? get error => _error;
  String? get selectedCategory => _selectedCategory;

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
        final result = await _api.fetchProductsByCategory(_selectedCategory!);
        _products = result;
        _hasMore = false;
      }
    } catch (e) {
      _error = e.toString();
      _products = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadMore() async {
    if (_isLoading ||
        _isLoadingMore ||
        !_hasMore ||
        _selectedCategory != null) {
      return;
    }
    _isLoadingMore = true;
    notifyListeners();
    try {
      final previousLength = _products.length;
      _limit += _pageSize;
      final result = await _api.fetchProducts(limit: _limit);
      _products = result;

      _hasMore = result.length >= _limit && result.length > previousLength;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoadingMore = false;
      notifyListeners();
    }
  }

  Future<void> onRefresh() async {
    _limit = _pageSize;
    _searchPool = [];
    await fetchProduct();
  }

  Future<void> selectCategory(String? category) async {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    _limit = _pageSize;
    _hasMore = true;
    await fetchProduct();
  }

  Future<List<Product>> searchProducts(String query) async {
    if (_searchPool.isEmpty) {
      _searchPool = await _api.fetchProducts();
    }
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return _searchPool;
    return _searchPool.where((p) => p.name.toLowerCase().contains(q)).toList();
  }
}
