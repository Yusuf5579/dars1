import 'package:flutter/material.dart';

class Coffee {
  final String title;
  final String description;
  final List<String> ingredients;
  final List<Review> reviews;
  final String image;
  final int id;

  Coffee({
    required this.title,
    required this.description,
    required this.ingredients,
    required this.image,
    required this.id,
    required this.reviews,
  });

  factory Coffee.fromJson(Map<String, dynamic> json) {
    return Coffee(
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      reviews: (json['reviews'] as List? ?? [])
          .map((e) => Review.fromJson(e))
          .toList(),
      ingredients: json['ingredients'] == null
          ? []
          : (json['ingredients'] as List<String?>).map((e) => e ?? '').toList(),
      image: json['image'] as String? ?? '',
      id: json['id'] as int? ?? 0,
    );
  }
}

class Review {
  final String name;
  final String comment;
  final int stars;

  const Review({
    required this.name,
    required this.comment,
    required this.stars,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      name: json['name'] as String? ?? '',
      comment: json['comment'] as String? ?? '',
      stars: json['stars'] as int? ?? 0,
    );
  }
}
