import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:north_star_rewire/presentation/screens/onboarding_screen.dart';

void main() {
  testWidgets('OnboardingScreen renders without ListTile DecoratedBox assertion', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: OnboardingScreen(initialAlias: 'Project Phoenix'),
        ),
      ),
    );

    expect(find.text('Behavioral-Only Scope Notice'), findsOneWidget);
    expect(find.byType(CheckboxListTile), findsOneWidget);

    // Tap the checkbox list tile to ensure ink splash and assertions succeed
    await tester.tap(find.byType(CheckboxListTile));
    await tester.pumpAndSettle();

    final checkbox = tester.widget<CheckboxListTile>(find.byType(CheckboxListTile));
    expect(checkbox.value, isTrue);
  });
}
