import 'package:flutter/material.dart';

class Product {
  final String id;
  final String name;
  final String subtitle;
  final double price;
  final double? originalPrice;
  final double rating;
  final int reviews;
  final String category;
  bool isFavorite;
  final String imageUrl;
  final Color color;

  Product({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.price,
    this.originalPrice,
    required this.rating,
    required this.reviews,
    required this.category,
    required this.isFavorite,
    required this.imageUrl,
    required this.color,
  });

  String get formattedPrice => '\$${price.toStringAsFixed(0).replaceAllMapped(
        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
        (match) => '${match[1]},',
      )}';

  String get formattedOriginalPrice => originalPrice != null
      ? '\$${originalPrice!.toStringAsFixed(0).replaceAllMapped(
            RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
            (match) => '${match[1]},',
          )}'
      : '';

  int get discountPercent => originalPrice != null
      ? ((1 - price / originalPrice!) * 100).round()
      : 0;
}
