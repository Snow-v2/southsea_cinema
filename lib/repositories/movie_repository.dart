import 'dart:convert';
import 'package:southsea_cinema/models/movie.dart';
import 'package:flutter/services.dart';

class MovieRepository {
  List<Movie> getMovies() {
    return [
      Movie(
        id: '1',
        title: 'Rush Hour',
        synopsis:
            'Two cops from different cultures, who cannot stand each other, team up to save the kidnapped 11-year-old daughter of a diplomat.',
        ageRating: 'PG-13',
        screeningTime: 'Friday 7:00 PM',
        ticketPrice: 7.50,
        posterImagePath: 'assets/images/rush_hour.jpg',
      ),
      Movie(
        id: '2',
        title: 'Tropic Thunder',
        synopsis:
            'Through a series of freak occurrences, a group of actors shooting a big-budget war movie are forced to become the soldiers they are portraying.',
        ageRating: '15',
        screeningTime: 'Saturday 6:00 PM',
        ticketPrice: 7.50,
        posterImagePath: 'assets/images/tropic_thunder.jpg',
      ),
      Movie(
        id: '3',
        title: 'Dune: Part Two',
        synopsis:
            'Paul Atreides unites with Chani and the Fremen while seeking revenge against the conspirators who destroyed his family. Facing a choice between the love of his life and the fate of the universe, he must prevent a terrible future only he can foresee.',
        ageRating: 'PG-13',
        screeningTime: 'Sunday 8:00 PM',
        ticketPrice: 7.50,
        posterImagePath: 'assets/images/dune_part_two.jpg',
      ),
    ];
  }

  Future<List<Movie>> loadMoviesFromAsset() async {
    final jsonString = await rootBundle.loadString('assets/data/movies.json');
    final List<dynamic> jsonList = jsonDecode(jsonString) as List<dynamic>;

    return jsonList
        .map((json) => Movie.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Movie? getMovieById(String id) {
    for (final movie in getMovies()) {
      if (movie.id == id) {
        return movie;
      }
    }
    return null;
  }
}
