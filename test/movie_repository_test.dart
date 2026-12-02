import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/repositories/movie_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Movie repository tests', () {
    final repository = MovieRepository();

    test('Returns all three movies', () {
      final movies = repository.getMovies();

      expect(movies.length, 3);
      expect(movies[0].title, 'Rush Hour');
      expect(movies[1].title, 'Tropic Thunder');
      expect(movies[2].title, 'Dune: Part Two');
    });

    test('Finds a movie using its ID', () {
      final movie = repository.getMovieById('1');

      expect(movie, isNotNull);
      expect(movie!.title, 'Rush Hour');
    });

    test('Returns null when the movie ID does not exist', () {
      final movie = repository.getMovieById('99');

      expect(movie, isNull);
    });

    test('Loads every movie from the JSON asset', () async {
      final movies = await repository.loadMoviesFromAsset();

      expect(movies.length, 3);
      expect(
        movies.map((movie) => movie.title).toList(),
        ['Rush Hour', 'Tropic Thunder', 'Dune: Part Two'],
      );
    });
  });
}
