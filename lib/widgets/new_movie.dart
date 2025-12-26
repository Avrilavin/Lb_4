import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../models/category.dart';
import '../data/dummy_data.dart';

class NewMovie extends StatefulWidget {
  final Movie? movie;
  final void Function(Movie movie) onSave;

  const NewMovie({super.key, this.movie, required this.onSave});

  @override
  State<NewMovie> createState() => _NewMovieState();
}

class _NewMovieState extends State<NewMovie> {
  final _titleController = TextEditingController();
  final _ratingController = TextEditingController();
  MovieCategory _selectedCategory = availableCategories.first;

  @override
  void initState() {
    super.initState();
    if (widget.movie != null) {
      _titleController.text = widget.movie!.title;
      _ratingController.text = widget.movie!.rating.toString();
      _selectedCategory = availableCategories.firstWhere(
        (c) => c.id == widget.movie!.categoryId,
      );
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _ratingController.dispose();
    super.dispose();
  }

  void _submitData() {
    final enteredTitle = _titleController.text;
    final enteredRating = double.tryParse(_ratingController.text);

    if (enteredTitle.trim().isEmpty ||
        enteredRating == null ||
        enteredRating < 0 ||
        enteredRating > 10) {
      return;
    }

    final movieData = Movie(
      id: widget.movie?.id ?? DateTime.now().toString(),
      title: enteredTitle,
      rating: enteredRating,
      categoryId: _selectedCategory.id,
    );

    widget.onSave(movieData);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final keyboardSpace = MediaQuery.of(context).viewInsets.bottom;

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.fromLTRB(16, 16, 16, keyboardSpace + 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              widget.movie == null ? 'Add New Movie' : 'Edit Movie',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder(),
              ),
              textCapitalization: TextCapitalization.sentences,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _ratingController,
                    decoration: const InputDecoration(
                      labelText: 'Rating (0-10)',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: DropdownButtonFormField<MovieCategory>(
                    value: _selectedCategory,
                    items: availableCategories.map((category) {
                      return DropdownMenuItem(
                        value: category,
                        child: Row(
                          children: [
                            Icon(
                              category.icon,
                              size: 16,
                              color: category.color,
                            ),
                            const SizedBox(width: 8),
                            Text(category.title),
                          ],
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        if (value != null) _selectedCategory = value;
                      });
                    },
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 15,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Cancel'),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _submitData,
                  child: const Text('Save'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
