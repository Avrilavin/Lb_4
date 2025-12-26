import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../models/movie.dart';
import '../widgets/category_item.dart';
import '../models/category.dart';
import 'movies_screen.dart';

class CategoriesScreen extends StatelessWidget {
  final List<Movie> movies;
  final void Function(Movie) onRemoveMovie;
  final void Function(Movie) onEditMovie;

  const CategoriesScreen({
    super.key,
    required this.movies,
    required this.onRemoveMovie,
    required this.onEditMovie,
  });

  void _selectCategory(BuildContext context, MovieCategory category) {
    final filteredMovies = movies
        .where((m) => m.categoryId == category.id)
        .toList();

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => MoviesScreen(
          movies: filteredMovies,
          onRemoveMovie: onRemoveMovie,
          onEditMovie: onEditMovie,
          pageTitle: category.title,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GridView(
      padding: const EdgeInsets.all(24),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 3 / 2,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
      ),
      children: availableCategories.map((category) {
        final count = movies.where((m) => m.categoryId == category.id).length;
        return CategoryItem(
          category: category,
          movieCount: count,
          onSelectCategory: () => _selectCategory(context, category),
        );
      }).toList(),
    );
  }
}
