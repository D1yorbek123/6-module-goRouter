import 'package:flutter/material.dart';

import '../services/api_service.dart';

/// Kategoriyalar (category api) uchun provider.
///
/// Platzi Store darsidagi `CatalogProvider` mantiqi: `fetchAll` orqali
/// barcha kategoriyalarni olib kelamiz va state'ni UI'dan alohida boshqaramiz.
class CatalogProvider extends ChangeNotifier {
  CatalogProvider({ApiService? apiService})
      : _api = apiService ?? ApiService();

  final ApiService _api;

  List<String> _categories = [];
  bool _isLoading = false;
  String? _error;

  List<String> get categories => _categories;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchAll() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _categories = await _api.fetchCategories();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
