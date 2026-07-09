import 'package:flutter/material.dart';

class Review {
  final String name;
  final int rating;
  final String date;
  final String title;
  final String description;
  final Color avatarColor;

  const Review({
    required this.name,
    required this.rating,
    required this.date,
    required this.title,
    required this.description,
    required this.avatarColor,
  });

  static final List<Review> sampleReviews = [
    const Review(
      name: 'Jessie Phelps',
      rating: 5,
      date: 'Jan 06, 2020',
      title: 'Great chair',
      description:
          'The size and color blends well with our mid century home. Sturdy and comfortable. Very happy with this purchase!',
      avatarColor: Color(0xFF4CAF50),
    ),
    const Review(
      name: 'Larry May',
      rating: 5,
      date: 'Dec 14, 2019',
      title: 'Love new chairs',
      description:
          'Very happy with my new chair. This is a great addition to my office.',
      avatarColor: Color(0xFF2196F3),
    ),
    const Review(
      name: 'Bradley Parks',
      rating: 4,
      date: 'Dec 11, 2019',
      title: 'Place to relax in bedroom',
      description:
          'Well worth the long wait for delivery. Nice comfy spot to decompress at the end of the day and enjoy a good book.',
      avatarColor: Color(0xFFFF9800),
    ),
    const Review(
      name: 'Jackson Rogers',
      rating: 3,
      date: 'Nov 12, 2019',
      title: 'A bit of a wait, but worth it.',
      description:
          'Goes great with our decor. Professional delivery, too. Thanks.',
      avatarColor: Color(0xFF9C27B0),
    ),
    const Review(
      name: 'Sarah Chen',
      rating: 5,
      date: 'Oct 28, 2019',
      title: 'Absolutely love it',
      description:
          'Perfect addition to our living room. The quality is outstanding and the color is even better in person.',
      avatarColor: Color(0xFFE91E63),
    ),
  ];
}

