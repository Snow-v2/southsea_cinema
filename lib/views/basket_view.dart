import 'package:flutter/material.dart';
import 'package:southsea_cinema/repositories/basket_repository.dart';

class BasketView extends StatefulWidget {
  const BasketView({super.key});

  @override
  State<BasketView> createState() => _BasketViewState();
}

class _BasketViewState extends State<BasketView> {
  final BasketRepository basket = BasketRepository.instance;

  static const double serviceCharge = 4.00;

  double get totalDue {
    if (basket.items.isEmpty) return 0;
    return basket.totalPrice + serviceCharge;
  }

  @override
  Widget build(BuildContext context) {
    final items = basket.items;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Basket'),
      ),
      body: Column(
        children: [
          Expanded(
            child: items.isEmpty
                ? const Center(child: Text('Your basket is empty.'))
                : ListView.builder(
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final item = items[index];

                      return ListTile(
                        title: Text(
                          item.movie.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        subtitle: Text(
                          '${item.movie.screeningTime}\n'
                          '${item.movie.ageRating} · ${item.quantity} ticket(s)',
                          style: const TextStyle(color: Colors.white70),
                        ),
                        isThreeLine: true,
                        trailing: SizedBox(
                          width: 130,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Flexible(
                                child: Text(
                                  '£${item.totalPrice.toStringAsFixed(2)}',
                                  textAlign: TextAlign.end,
                                  style: const TextStyle(color: Colors.white),
                                ),
                              ),
                              IconButton(
                                tooltip: 'Remove one ticket',
                                icon: const Icon(
                                  Icons.remove_circle_outline,
                                  color: Colors.white,
                                ),
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(
                                  minWidth: 40,
                                  minHeight: 40,
                                ),
                                onPressed: () {
                                  setState(() {
                                    basket.removeItem(item.movie.id);
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _priceRow('Tickets', basket.totalPrice),
                _priceRow(
                  'Service charge',
                  items.isEmpty ? 0 : serviceCharge,
                ),
                const Divider(),
                _priceRow('Total due', totalDue, isTotal: true),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text('Update Order'),
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      if (basket.items.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Your basket is empty.'),
                          ),
                        );
                        return;
                      }

                      setState(() {
                        basket.clearBasket();
                      });

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Checkout complete. Your basket has been cleared.',
                          ),
                        ),
                      );
                    },
                    child: const Text('Buy Tickets'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _priceRow(
    String label,
    double amount, {
    bool isTotal = false,
  }) {
    final textStyle = TextStyle(
      color: Colors.white,
      fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: textStyle),
          Text(
            '£${amount.toStringAsFixed(2)}',
            style: textStyle,
          ),
        ],
      ),
    );
  }
}