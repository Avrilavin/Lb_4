import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../widgets/movie_list_item.dart';
import '../widgets/new_movie.dart';

class MoviesScreen extends StatelessWidget {
  final List<Movie> movies;
  final void Function(Movie) onRemoveMovie;
  final void Function(Movie) onEditMovie;
  final String? pageTitle;

  const MoviesScreen({
    super.key,
    required this.movies,
    required this.onRemoveMovie,
    required this.onEditMovie,
    this.pageTitle,
  });

  void _openEditModal(BuildContext context, Movie movie) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) => NewMovie(movie: movie, onSave: onEditMovie),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget content = const Center(child: Text("No movies found. Add one!"));

    if (movies.isNotEmpty) {
      content = ListView.builder(
        itemCount: movies.length,
        itemBuilder: (context, index) {
          final movie = movies[index];
          return Dismissible(
            key: ValueKey(movie.id),
            direction: DismissDirection.endToStart,
            background: Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 20),
              margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.error,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.delete, color: Colors.white, size: 28),
            ),
            onDismissed: (direction) {
              onRemoveMovie(movie);
            },
            child: MovieListItem(
              movie: movie,
              onTap: () => _openEditModal(context, movie),
            ),
          );
        },
      );
    }

    if (pageTitle != null) {
      return Scaffold(
        appBar: AppBar(title: Text(pageTitle!)),
        body: content,
      );
    }

    return content;
  }
}
