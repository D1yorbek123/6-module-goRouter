import 'package:flutter/material.dart';

class Product {
  final int id;
  final String name;
  final double price;
  final String category;
  final String image;
  final String description;
  final double rating;
  final int reviewCount;
  final Color bgColor;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.image,
    required this.description,
    required this.rating,
    required this.reviewCount,
    required this.bgColor,
  });

  static const List<Color> _bgPalette = [
    Color(0xFFDCF0FF),
    Color(0xFFFFF3D4),
    Color(0xFFD4EEEE),
    Color(0xFFFFF0E0),
    Color(0xFFE8E0F0),
    Color(0xFFFDE4E1),
  ];

  factory Product.fromJson(Map<String, dynamic> json) {
    final rating = json['rating'] as Map<String, dynamic>?;
    final id = (json['id'] as num?)?.toInt() ?? 0;
    return Product(
      id: id,
      name: json['title'] as String? ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      category: json['category'] as String? ?? '',
      image: json['image'] as String? ?? '',
      description: json['description'] as String? ?? '',
      rating: (rating?['rate'] as num?)?.toDouble() ?? 0.0,
      reviewCount: (rating?['count'] as num?)?.toInt() ?? 0,
      bgColor: _bgPalette[id % _bgPalette.length],
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is Product && other.id == id);

  @override
  int get hashCode => id.hashCode;
}
