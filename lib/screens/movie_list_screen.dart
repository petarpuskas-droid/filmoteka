import 'package:flutter/material.dart';

import 'movie_form_screen.dart';
import '../models/movies.dart';


class MovieListScreen extends StatefulWidget {
  const MovieListScreen({super.key});

  @override
  State<MovieListScreen> createState() => _MovieListScreenState();
}

class _MovieListScreenState extends State<MovieListScreen> {
  // final _titles = ["Interstellar", "Shrek", "Breaking Bad"];

  final List<Movie> _movies = [
    Movie(
      id: 1,
      title: "Shrek", 
      year: 2011, 
      type: MovieType.film, 
      genre: "Animirani", 
      rating: 1, 
      watched: true, 
      favourite: false),
    Movie(
      id: 2,
      title: "Interstellar", 
      year: 2023, 
      type: MovieType.film, 
      genre: "Znanstvena fantastika", 
      rating: 10, 
      watched: true, 
      favourite: false),
    Movie(
      id: 3,
      title: "Breaking bad", 
      year: 2024, 
      type: MovieType.series, 
      genre: "Akcija", 
      rating: 100, 
      watched: true, 
      favourite: true)
  ];

  

  String _query = "";

  void _openForm() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: ((context) => const MovieFormScreen())),
    );
  }

  @override
  Widget build(BuildContext context) {
    final found = _movies
      .where((movie)=> movie.title.toLowerCase().contains(_query.toLowerCase()))
      .toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Filmoteka")),
      floatingActionButton: FloatingActionButton(
        onPressed: _openForm,
        child: const Icon(Icons.add),
        ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: const InputDecoration(
                labelText: "Traži",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder()
              ),
              onChanged: (value) {
                setState(() {
                  _query = value;
                });
              },
              
            )
        ),
        Text("Pronađeno: ${found.length}"),
        Expanded(
          child: ListView(
            children: [
              for (final movie in found) 
                ListTile(title: Text(movie.title))
            ],
           )
          )
        ],
      )
    );
  }
}
