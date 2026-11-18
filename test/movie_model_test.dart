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
  });
}
