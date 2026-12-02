import 'package:flutter/material.dart';
import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/widgets/nav_drawer.dart';
import 'package:southsea_cinema/widgets/primary_button.dart';
import 'package:southsea_cinema/models/basket_item.dart';
import 'package:southsea_cinema/repositories/basket_repository.dart';

class MovieListing extends StatefulWidget {
  final Movie movie;

  const MovieListing({
    super.key,
    required this.movie,
  });

  @override
  State<MovieListing> createState() => _MovieListingState();
}

class _MovieListingState extends State<MovieListing> {
  int ticketQuantity = 0;
  String bookingMessage = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(appTitle),
      ),
      drawer: const NavDrawer(),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${widget.movie.title} (${widget.movie.ageRating})',
                style: cinemaHeaderStyle,
              ),
              const SizedBox(height: 16),
              Image.asset(
                widget.movie.posterImagePath,
                height: 300,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 16),
              const Text('Southsea Cinema Room 3'),
              const SizedBox(height: 8),
              Text('Showtime: ${widget.movie.screeningTime}'),
              const SizedBox(height: 16),
              Text(widget.movie.synopsis),
              const SizedBox(height: 16),
              const Text(
                'Please note that Discounts/Membership Benefits '
                'will be applied at checkout after you have selected your tickets.',
              ),
              const SizedBox(height: 8),
              const Text('Select quantities (up to 5 in total)'),
              const SizedBox(height: 16),
              DropdownMenu<int>(
                initialSelection: ticketQuantity,
                onSelected: (int? value) {
                  if (value != null) {
                    setState(() {
                      ticketQuantity = value;
                      bookingMessage = '';
                    });
                  }
                },
                dropdownMenuEntries: [
                  DropdownMenuEntry(value: 0, label: '0'),
                  DropdownMenuEntry(value: 1, label: '1'),
                  DropdownMenuEntry(value: 2, label: '2'),
                  DropdownMenuEntry(value: 3, label: '3'),
                  DropdownMenuEntry(value: 4, label: '4'),
                  DropdownMenuEntry(value: 5, label: '5'),
                ],
              ),
              Text('Adult (${widget.movie.formattedPrice})'),
              const SizedBox(height: 16),
              PrimaryButton(
                label: 'Add to Order',
                onPressed: () {
                  if (ticketQuantity == 0) return;

                  BasketRepository.instance.addItem(
                    BasketItem(
                      movie: widget.movie,
                      quantity: ticketQuantity,
                    ),
                  );

                  setState(() {
                    bookingMessage =
                        'Added $ticketQuantity tickets to your order.';
                  });
                },
              ),
              Text(bookingMessage),
            ],
          ),
        ),
      ),
    );
  }
}
