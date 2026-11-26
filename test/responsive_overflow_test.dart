import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:north_star_rewire/presentation/screens/patterns_screen.dart';
import 'package:north_star_rewire/presentation/widgets/recovery_graph_widget.dart';

void main() {
  testWidgets('RecoveryGraphWidget renders on narrow screen without overflow', (tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: RecoveryGraphWidget(
                logs: [],
                cleanDays: 14,
              ),
            ),
          ),
        ),
      ),
    );

    expect(find.text('RECOVERY GRAPH'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('PatternsScreen renders on narrow screen without overflow', (tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: Scaffold(
            body: PatternsScreen(),
          ),
        ),
      ),
    );

    expect(find.text('Trigger Patterns'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
