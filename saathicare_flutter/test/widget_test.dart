// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:saathicare/main.dart';

void main() {
  testWidgets(
    'Home screen renders cleanly on laptop and phone without prototype labels',
    (tester) async {
      // Laptop viewport
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const SaathiCareApp());
      await tester.pump(const Duration(milliseconds: 900));

      expect(find.text("Your parents don't have to go alone"), findsOneWidget);
      expect(find.text('Book a helper'), findsWidgets);
      expect(find.text('Track a visit'), findsWidgets);
      expect(find.text('How it works'), findsOneWidget);
      expect(find.text('Dedicated Hospital Companion Service'), findsOneWidget);

      // Ensure removed labels do not appear anywhere in the live UI.
      expect(find.textContaining('Prototype'), findsNothing);
      expect(find.textContaining('dummy'), findsNothing);
      expect(find.textContaining('peizhen'), findsNothing);
      expect(find.textContaining('No login'), findsNothing);

      // Phone viewport
      tester.view.physicalSize = const Size(390, 844);
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text("Your parents don't have to go alone"), findsOneWidget);
    },
  );
}
