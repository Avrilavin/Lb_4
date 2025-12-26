import 'package:flutter/material.dart';
import '../models/category.dart';

class CategoryItem extends StatelessWidget {
  final MovieCategory category;
  final int movieCount;
  final void Function() onSelectCategory;

  const CategoryItem({
    super.key,
    required this.category,
    required this.movieCount,
    required this.onSelectCategory,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onSelectCategory,
      splashColor: Theme.of(context).primaryColor,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [
              category.color.withOpacity(0.55),
              category.color.withOpacity(0.9),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              category.title,
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Movies: $movieCount',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium!.copyWith(color: Colors.white70),
            ),
            const Spacer(),
            Align(
              alignment: Alignment.bottomRight,
              child: Icon(category.icon, size: 30, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
