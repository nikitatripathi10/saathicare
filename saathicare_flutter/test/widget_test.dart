import 'package:flutter_test/flutter_test.dart';
import 'package:saathicare/main.dart';

void main() {
  testWidgets('Home screen displays headline, CTAs, and prototype banner', (
    tester,
  ) async {
    await tester.pumpWidget(const SaathiCareApp());
    // ConnectionBadge uses a gentle continuous pulse, so pump fixed frames.
    await tester.pump(const Duration(milliseconds: 700));

    expect(find.text("Your parents don't have to go alone"), findsOneWidget);
    expect(find.text('Book a helper'), findsOneWidget);
    expect(find.text('Track a visit'), findsOneWidget);
    expect(find.text('How it works'), findsOneWidget);
    expect(
      find.text('Prototype: do not enter real details — dummy data only.'),
      findsOneWidget,
    );
  });
}
