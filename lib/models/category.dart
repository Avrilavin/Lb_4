import 'package:flutter/material.dart';

enum CategoryId { comedy, drama, action, scifi }

class MovieCategory {
  final String id;
  final String title;
  final IconData icon;
  final Color color;

  const MovieCategory({
    required this.id,
    required this.title,
    required this.icon,
    required this.color,
  });
}
