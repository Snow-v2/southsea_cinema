import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/main.dart';
import 'package:southsea_cinema/constants.dart';

void main() {
  testWidgets('Home page displays movies and booking buttons',
      (WidgetTester tester) async {
    await tester.pumpWidget(const SouthseaCinemaApp());

    // Wait for the movies to load from the JSON asset.
    await tester.pumpAndSettle();

    expect(find.text(appTitle), findsOneWidget);

    expect(find.text('Rush Hour'), findsOneWidget);
    expect(find.text('Book Now'), findsWidgets);

    await tester.scrollUntilVisible(
      find.text('Tropic Thunder'),
      300,
    );
    await tester.pumpAndSettle();

    expect(find.text('Tropic Thunder'), findsOneWidget);
    expect(find.text('Book Now'), findsWidgets);

    await tester.scrollUntilVisible(
      find.text('Dune: Part Two'),
      300,
    );
    await tester.pumpAndSettle();

    expect(find.text('Dune: Part Two'), findsOneWidget);
    expect(find.text('Book Now'), findsWidgets);
  });
}
