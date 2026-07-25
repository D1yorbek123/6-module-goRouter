import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product.dart';

class AuthSession {
  const AuthSession({required this.token, required this.user});

  final String token;
  final StoreUser user;
}

class StoreUser {
  const StoreUser({
    required this.id,
    required this.email,
    required this.username,
    required this.password,
    required this.firstName,
    required this.lastName,
  });

  final int id;
  final String email;
  final String username;
  final String password;
  final String firstName;
  final String lastName;

  factory StoreUser.fromJson(Map<String, dynamic> json) {
    final name = json['name'] as Map<String, dynamic>? ?? const {};
    return StoreUser(
      id: (json['id'] as num?)?.toInt() ?? 0,
      email: json['email']?.toString() ?? '',
      username: json['username']?.toString() ?? '',
      password: json['password']?.toString() ?? '',
      firstName: name['firstname']?.toString() ?? '',
      lastName: name['lastname']?.toString() ?? '',
    );
  }
}

class ApiService {
  ApiService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;
  static const String _baseUrl = 'https://fakestoreapi.com';

  Uri _uri(String path, [Map<String, dynamic>? query]) => Uri.parse(
    '$_baseUrl$path',
  ).replace(queryParameters: query?.map((k, v) => MapEntry(k, '$v')));

  Future<List<StoreUser>> fetchUsers() async {
    final response = await _client.get(_uri('/users'));
    if (response.statusCode != 200) {
      throw Exception(
        'Foydalanuvchilarni yuklashda xatolik: ${response.statusCode}',
      );
    }

    final data = jsonDecode(response.body) as List<dynamic>;
    return data
        .map((e) => StoreUser.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<AuthSession> login({
    required String emailOrUsername,
    required String password,
  }) async {
    final users = await fetchUsers();
    final normalizedEmail = emailOrUsername.trim().toLowerCase();
    final normalizedPassword = password.trim();
    final matchedUser = users.cast<StoreUser?>().firstWhere(
      (user) =>
          user?.email.toLowerCase() == normalizedEmail &&
          user?.password == normalizedPassword,
      orElse: () => null,
    );

    if (matchedUser == null) {
      throw Exception("FakeStoreAPI'da bunday email yoki parol topilmadi");
    }

    final response = await _client.post(
      _uri('/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'username': matchedUser.username,
        'password': normalizedPassword,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final token = data['token']?.toString();
      if (token != null && token.isNotEmpty) {
        return AuthSession(token: token, user: matchedUser);
      }
    }

    final fallbackToken = base64Url.encode(
      utf8.encode('fakestore-user-${matchedUser.id}'),
    );
    return AuthSession(token: fallbackToken, user: matchedUser);
  }

  Future<StoreUser> createUser({
    required String fullName,
    required String email,
    required String password,
  }) async {
    final parts = fullName.trim().split(RegExp(r'\s+'));
    final firstName = parts.isNotEmpty ? parts.first : fullName.trim();
    final lastName = parts.length > 1 ? parts.sublist(1).join(' ') : '';
    final username = email.trim().split('@').first.toLowerCase();

    final response = await _client.post(
      _uri('/users'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'email': email.trim(),
        'username': username,
        'password': password,
        'name': {'firstname': firstName, 'lastname': lastName},
        'address': {
          'city': 'Tashkent',
          'street': 'Bootcamp',
          'number': 10,
          'zipcode': '100000',
          'geolocation': {'lat': '41.2995', 'long': '69.2401'},
        },
        'phone': '+998901234567',
      }),
    );

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception("Ro'yxatdan o'tishda xatolik: ${response.statusCode}");
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    return StoreUser.fromJson(data);
  }

  Future<List<String>> fetchCategories() async {
    final response = await _client.get(_uri('/products/categories'));
    if (response.statusCode != 200) {
      throw Exception(
        'Kategoriyalarni yuklashda xatolik: ${response.statusCode}',
      );
    }
    final data = jsonDecode(response.body) as List<dynamic>;
    return data.map((e) => e.toString()).toList();
  }

  Future<List<Product>> fetchProducts({int? limit}) async {
    final response = await _client.get(
      _uri('/products', limit != null ? {'limit': limit} : null),
    );
    if (response.statusCode != 200) {
      throw Exception(
        'Mahsulotlarni yuklashda xatolik: ${response.statusCode}',
      );
    }
    final data = jsonDecode(response.body) as List<dynamic>;
    return data
        .map((e) => Product.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<List<Product>> fetchProductsByCategory(String category) async {
    final response = await _client.get(
      _uri('/products/category/${Uri.encodeComponent(category)}'),
    );
    if (response.statusCode != 200) {
      throw Exception(
        'Mahsulotlarni yuklashda xatolik: ${response.statusCode}',
      );
    }
    final data = jsonDecode(response.body) as List<dynamic>;
    return data
        .map((e) => Product.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
