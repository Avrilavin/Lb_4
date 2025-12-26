import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../widgets/new_movie.dart';
import 'categories_screen.dart';
import 'movies_screen.dart';

class TabsScreen extends StatefulWidget {
  final void Function() onToggleTheme;
  final bool isDarkMode;

  const TabsScreen({
    super.key,
    required this.onToggleTheme,
    required this.isDarkMode,
  });

  @override
  State<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends State<TabsScreen> {
  int _selectedPageIndex = 0;

  final List<Movie> _userMovies = [
    Movie(id: 'm1', title: "Interstellar", rating: 8.6, categoryId: 'c4'),
    Movie(id: 'm2', title: "Joker", rating: 8.4, categoryId: 'c2'),
    Movie(id: 'm3', title: "Home Alone", rating: 7.6, categoryId: 'c1'),
    Movie(id: 'm4', title: "The Emoji Movie", rating: 3.2, categoryId: 'c1'),
    Movie(id: 'm5', title: "Avatar 2", rating: 7.8, categoryId: 'c4'),
  ];

  void _showInfoMessage(String message) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  void _addMovie(Movie movie) {
    setState(() {
      _userMovies.add(movie);
    });
    _showInfoMessage('Movie added!');
  }

  void _editMovie(Movie movie) {
    final index = _userMovies.indexWhere((m) => m.id == movie.id);
    if (index != -1) {
      setState(() {
        _userMovies[index] = movie;
      });
    }
  }

  void _removeMovie(Movie movie) {
    final movieIndex = _userMovies.indexOf(movie);
    setState(() {
      _userMovies.remove(movie);
    });

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${movie.title} deleted.'),
        duration: const Duration(seconds: 3),
        action: SnackBarAction(
          label: 'UNDO',
          onPressed: () {
            setState(() {
              _userMovies.insert(movieIndex, movie);
            });
          },
        ),
      ),
    );
  }

  void _openAddMovieOverlay() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) => NewMovie(onSave: _addMovie),
    );
  }

  void _selectPage(int index) {
    setState(() {
      _selectedPageIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget activePage = CategoriesScreen(
      movies: _userMovies,
      onRemoveMovie: _removeMovie,
      onEditMovie: _editMovie,
    );
    String activePageTitle = 'Categories';

    if (_selectedPageIndex == 1) {
      activePage = MoviesScreen(
        movies: _userMovies,
        onRemoveMovie: _removeMovie,
        onEditMovie: _editMovie,
      );
      activePageTitle = 'All Movies';
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(activePageTitle),
        actions: [
          IconButton(
            onPressed: widget.onToggleTheme,
            icon: Icon(widget.isDarkMode ? Icons.light_mode : Icons.dark_mode),
          ),
          IconButton(
            onPressed: _openAddMovieOverlay,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: activePage,
      bottomNavigationBar: BottomNavigationBar(
        onTap: _selectPage,
        currentIndex: _selectedPageIndex,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'Categories',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.movie), label: 'Movies'),
        ],
      ),
    );
  }
}
