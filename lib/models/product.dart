import 'package:flutter/material.dart';

class Product {
  final String name;
  final double price;
  final String category;
  final String image;
  final Color bgColor;
  final double rating;
  final int reviewCount;

  const Product({
    required this.name,
    required this.price,
    required this.category,
    required this.image,
    required this.bgColor,
    required this.rating,
    required this.reviewCount,
  });

  static final List<Product> all = [
    const Product(
      name: 'Orange Chair',
      price: 879.00,
      category: 'Furniture',
      image: 'assets/img/kreslo.png',
      bgColor: Color(0xFFDCF0FF),
      rating: 4.0,
      reviewCount: 124,
    ),
    const Product(
      name: 'Mountain Bike',
      price: 2800.00,
      category: 'Electronic',
      image: 'assets/img/velik.png',
      bgColor: Color(0xFFDCF0FF),
      rating: 5.0,
      reviewCount: 89,
    ),
    const Product(
      name: 'Water Bottle',
      price: 45.00,
      category: 'New',
      image: 'assets/img/idish.png',
      bgColor: Color(0xFFFFF3D4),
      rating: 4.0,
      reviewCount: 56,
    ),
    const Product(
      name: 'Rains Backpack Pacific',
      price: 80.00,
      category: 'Fashion',
      image: 'assets/img/shumka.png',
      bgColor: Color(0xFFD4EEEE),
      rating: 4.0,
      reviewCount: 78,
    ),
    const Product(
      name: 'Camber Table Lamp',
      price: 120.00,
      category: 'Electronic',
      image: 'assets/img/chiroq.png',
      bgColor: Color(0xFFFFF0E0),
      rating: 4.5,
      reviewCount: 34,
    ),
    const Product(
      name: 'Headphones',
      price: 350.00,
      category: 'Electronic',
      image: 'assets/img/quloqchin.png',
      bgColor: Color(0xFFE8E0F0),
      rating: 4.5,
      reviewCount: 210,
    ),
  ];
}

