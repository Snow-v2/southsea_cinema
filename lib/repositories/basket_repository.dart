import 'package:southsea_cinema/models/basket_item.dart';

class BasketRepository {
  static final BasketRepository instance = BasketRepository();
  final List<BasketItem> _items = [];

  List<BasketItem> get items => List.unmodifiable(_items);

  double get totalPrice =>
      _items.fold(0, (total, item) => total + item.totalPrice);

  void addItem(BasketItem item) {
    final index = _items.indexWhere(
      (existing) => existing.movie.id == item.movie.id,
    );

    if (index == -1) {
      _items.add(item);
    } else {
      _items[index].quantity += item.quantity;
    }
  }

  void removeItem(String movieId) {
    final index = _items.indexWhere(
      (item) => item.movie.id == movieId,
    );

    if (index == -1) return;

    _items[index].quantity--;

    if (_items[index].quantity <= 0) {
      _items.removeAt(index);
    }
  }

  void clearBasket() {
    _items.clear();
  }
}
