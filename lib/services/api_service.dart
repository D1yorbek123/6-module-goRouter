import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product.dart';

/// fakestoreapi.com bilan ishlovchi network qatlami.
///
/// Barcha HTTP so'rovlar shu yerda markazlashtirilgan, shu tufayli
/// providerlar faqat business-logika bilan shug'ullanadi.
class ApiService {
  ApiService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;
  static const String _baseUrl = 'https://fakestoreapi.com';

  Uri _uri(String path, [Map<String, dynamic>? query]) =>
      Uri.parse('$_baseUrl$path').replace(
        queryParameters: query?.map((k, v) => MapEntry(k, '$v')),
      );

  /// Barcha kategoriyalarni olib keladi: ["electronics", "jewelery", ...]
  Future<List<String>> fetchCategories() async {
    final response = await _client.get(_uri('/products/categories'));
    if (response.statusCode != 200) {
      throw Exception('Kategoriyalarni yuklashda xatolik: ${response.statusCode}');
    }
    final data = jsonDecode(response.body) as List<dynamic>;
    return data.map((e) => e.toString()).toList();
  }

  /// Mahsulotlarni olib keladi. Pagination uchun `limit` parametridan
  /// foydalanamiz (fakestoreapi faqat limitni qo'llab-quvvatlaydi).
  Future<List<Product>> fetchProducts({int? limit}) async {
    final response = await _client.get(
      _uri('/products', limit != null ? {'limit': limit} : null),
    );
    if (response.statusCode != 200) {
      throw Exception('Mahsulotlarni yuklashda xatolik: ${response.statusCode}');
    }
    final data = jsonDecode(response.body) as List<dynamic>;
    return data
        .map((e) => Product.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// Tanlangan kategoriyaga tegishli mahsulotlarni olib keladi.
  Future<List<Product>> fetchProductsByCategory(String category) async {
    final response = await _client.get(
      _uri('/products/category/${Uri.encodeComponent(category)}'),
    );
    if (response.statusCode != 200) {
      throw Exception('Mahsulotlarni yuklashda xatolik: ${response.statusCode}');
    }
    final data = jsonDecode(response.body) as List<dynamic>;
    return data
        .map((e) => Product.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
