import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/basket_item.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/repositories/basket_repository.dart';

Movie makeMovie(String id, double price) {
  return Movie(
    id: id,
    title: 'Test Movie',
    synopsis: 'A test movie.',
    ageRating: 'PG',
    screeningTime: 'Friday 7:00 PM',
    ticketPrice: price,
    posterImagePath: 'assets/images/test.jpg',
  );
}

void main() {
  late BasketRepository repository;
  late Movie movie;

  setUp(() {
    repository = BasketRepository();
    movie = makeMovie('1', 7.50);
  });

  test('adds an item to the basket', () {
    repository.addItem(BasketItem(movie: movie, quantity: 2));

    expect(repository.items.length, 1);
    expect(repository.items.first.quantity, 2);
    expect(repository.totalPrice, 15.00);
  });

  test('combines quantities for the same movie', () {
    repository.addItem(BasketItem(movie: movie, quantity: 1));
    repository.addItem(BasketItem(movie: movie, quantity: 2));

    expect(repository.items.length, 1);
    expect(repository.items.first.quantity, 3);
    expect(repository.totalPrice, 22.50);
  });

  test('removes one ticket and removes the item at zero', () {
    repository.addItem(BasketItem(movie: movie, quantity: 2));

    repository.removeItem(movie.id);
    expect(repository.items.first.quantity, 1);

    repository.removeItem(movie.id);
    expect(repository.items, isEmpty);
    expect(repository.totalPrice, 0);
  });

  test('clears the basket', () {
    repository.addItem(BasketItem(movie: movie, quantity: 2));

    repository.clearBasket();

    expect(repository.items, isEmpty);
    expect(repository.totalPrice, 0);
  });
}
