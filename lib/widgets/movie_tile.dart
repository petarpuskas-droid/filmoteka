import 'package:flutter/material.dart';

import '../models/movies.dart';

class MovieTile extends StatelessWidget {
  const MovieTile({
    super.key,
    required this.movie,
    required this.onWatchChanged
  });

  final Movie movie;
  final ValueChanged<bool> onWatchChanged; // prima funkciju

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Checkbox(
          value: movie.watched, 
          onChanged: (value) => onWatchChanged(value ?? false),
        ),
        Expanded(
          child: ListTile(
            title: Text(movie.title),
            subtitle: Text(
              "${movie.type == MovieType.film ? "Film" : "Serija"}, "
              "${movie.year}, ${movie.genre}, ocjena ${movie.rating.round()}"
            ),
            trailing: Icon(
              movie.favourite ? Icons.favorite : Icons.favorite_border,
              color: Colors.red,
            ),
          )
        )
      ],
    );
  }
}