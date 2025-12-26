import 'package:flutter/material.dart';
import '../models/category.dart';

const availableCategories = [
  MovieCategory(
    id: 'c1',
    title: 'Comedy',
    icon: Icons.sentiment_very_satisfied,
    color: Colors.orange,
  ),
  MovieCategory(
    id: 'c2',
    title: 'Drama',
    icon: Icons.theater_comedy,
    color: Colors.purple,
  ),
  MovieCategory(
    id: 'c3',
    title: 'Action',
    icon: Icons.local_fire_department,
    color: Colors.red,
  ),
  MovieCategory(
    id: 'c4',
    title: 'Sci-Fi',
    icon: Icons.rocket_launch,
    color: Colors.blue,
  ),
  MovieCategory(
    id: 'c5',
    title: 'Animation',
    icon: Icons.animation,
    color: Colors.pink,
  ),
];
