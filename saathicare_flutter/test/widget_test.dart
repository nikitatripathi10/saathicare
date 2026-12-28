// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:saathicare/main.dart';

void main() {
  testWidgets(
    'Overview renders all 6 service categories and sidebar cleanly on laptop and phone',
    (tester) async {
      // Laptop viewport (shows persistent Kite-style sidebar)
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const SaathiCareApp());
      await tester.pump(const Duration(milliseconds: 900));

      expect(find.text("Your parents don't have to go alone"), findsOneWidget);
      expect(find.text('Hospital Visit'), findsOneWidget);
      expect(find.text('Bank & Errands'), findsOneWidget);
      expect(find.text('Medicine & Groceries'), findsOneWidget);
      expect(find.text('Airport & Station'), findsOneWidget);
      expect(find.text('Home & Tech Help'), findsOneWidget);
      expect(find.text('Wellness Check-in'), findsOneWidget);
      expect(find.text('Companion Desk'), findsWidgets);
      expect(find.text('Admin Console'), findsWidgets);

      // Ensure removed labels do not appear anywhere in the live UI.
      expect(find.textContaining('Prototype'), findsNothing);
      expect(find.textContaining('dummy'), findsNothing);
      expect(find.textContaining('peizhen'), findsNothing);
      expect(find.textContaining('No login'), findsNothing);

      // Phone viewport (collapses sidebar into drawer)
      tester.view.physicalSize = const Size(390, 844);
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text("Your parents don't have to go alone"), findsOneWidget);
    },
  );
}
