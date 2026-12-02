import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/movie.dart';

void main() {
  group('Movie model tests', () {
    test('Movie details are saved correctly', () {
      final movie = Movie(
        id: '1',
        title: 'Rush Hour',
        synopsis: 'Two cops team up to save a kidnapped girl.',
        ageRating: 'PG-13',
        screeningTime: 'Friday 7:00 PM',
        ticketPrice: 7.50,
        posterImagePath: 'assets/images/rush_hour.jpg',
      );

      expect(movie.id, '1');
      expect(movie.title, 'Rush Hour');
      expect(movie.synopsis, 'Two cops team up to save a kidnapped girl.');
      expect(movie.ageRating, 'PG-13');
      expect(movie.screeningTime, 'Friday 7:00 PM');
      expect(movie.ticketPrice, 7.50);
      expect(movie.posterImagePath, 'assets/images/rush_hour.jpg');
    });

    test('Whole-pound prices show two decimal places', () {
      final movie = Movie(
        id: '2',
        title: 'Test Movie',
        synopsis: 'Test synopsis',
        ageRating: 'PG',
        screeningTime: 'Saturday 6:00 PM',
        ticketPrice: 10.0,
        posterImagePath: 'assets/images/rush_hour.jpg',
      );

      expect(movie.formattedPrice, '£10.00');
    });

    test('Prices with pence are displayed correctly', () {
      final movie = Movie(
        id: '3',
        title: 'Test Movie',
        synopsis: 'Test synopsis',
        ageRating: 'PG',
        screeningTime: 'Saturday 6:00 PM',
        ticketPrice: 7.50,
        posterImagePath: 'assets/images/rush_hour.jpg',
      );

      expect(movie.formattedPrice, '£7.50');
    });

    test('Movie is created from JSON with all fields', () {
      final movie = Movie.fromJson({
        'id': '1',
        'title': 'Rush Hour',
        'synopsis': 'A test synopsis.',
        'ageRating': 'PG-13',
        'screeningTime': 'Friday 7:00 PM',
        'ticketPrice': 7.5,
        'posterImagePath': 'assets/images/rush_hour.jpg',
      });

      expect(movie.id, '1');
      expect(movie.title, 'Rush Hour');
      expect(movie.synopsis, 'A test synopsis.');
      expect(movie.ageRating, 'PG-13');
      expect(movie.screeningTime, 'Friday 7:00 PM');
      expect(movie.ticketPrice, 7.5);
      expect(movie.posterImagePath, 'assets/images/rush_hour.jpg');
    });

    test('Movie converts to JSON with all fields', () {
      final movie = Movie(
        id: '2',
        title: 'Tropic Thunder',
        synopsis: 'Another test synopsis.',
        ageRating: '15',
        screeningTime: 'Saturday 6:00 PM',
        ticketPrice: 7.5,
        posterImagePath: 'assets/images/tropic_thunder.jpg',
      );

      expect(movie.toJson(), {
        'id': '2',
        'title': 'Tropic Thunder',
        'synopsis': 'Another test synopsis.',
        'ageRating': '15',
        'screeningTime': 'Saturday 6:00 PM',
        'ticketPrice': 7.5,
        'posterImagePath': 'assets/images/tropic_thunder.jpg',
      });
    });

    test('JSON whole-number prices are converted to double', () {
      final movie = Movie.fromJson({
        'id': '3',
        'title': 'Dune: Part Two',
        'synopsis': 'A third test synopsis.',
        'ageRating': 'PG-13',
        'screeningTime': 'Sunday 8:00 PM',
        'ticketPrice': 7,
        'posterImagePath': 'assets/images/dune_part_two.jpg',
      });

      expect(movie.ticketPrice, 7.0);
      expect(movie.formattedPrice, '£7.00');
    });
  });
}
