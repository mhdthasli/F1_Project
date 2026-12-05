import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:personal_project/app.dart';

void main() {
  testWidgets('opens the dashboard and updates the garage view', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Enter APEX'));
    await tester.pumpAndSettle();
    expect(find.text('ITALIAN GRAND PRIX'), findsOneWidget);
    expect(find.text('Sofia Costa'), findsOneWidget);
    expect(find.text('Kai Nakamura'), findsOneWidget);

    await tester.ensureVisible(find.text('Sofia Costa'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sofia Costa'));
    await tester.pumpAndSettle();
    expect(find.text('DRIVER PROFILE'), findsOneWidget);
    expect(find.text('TROPHY CABINET'), findsOneWidget);
    expect(find.text('RACE RESULTS'), findsOneWidget);
    expect(find.text('Race win'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Open Garage'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Open Garage'));
    await tester.pumpAndSettle();
    expect(find.text('FRONT WING'), findsOneWidget);

    final model = find.byKey(const ValueKey('garage-car-model'));
    final initial = tester.widget<CustomPaint>(model).painter!;
    await tester.drag(model, const Offset(56, 0));
    await tester.pumpAndSettle();
    expect(
      tester.widget<CustomPaint>(model).painter!.shouldRepaint(initial),
      isTrue,
    );

    await tester.tap(find.byTooltip('Reset car view'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<CustomPaint>(model).painter!.shouldRepaint(initial),
      isFalse,
    );

    await tester.tap(find.text('Cobalt'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<CustomPaint>(model).painter!.shouldRepaint(initial),
      isTrue,
    );

    expect(find.text('3D Driver'), findsNothing);

    await tester.tap(find.text('Blueprint'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Rear Wing'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Rear Wing'));
    await tester.pumpAndSettle();
    expect(find.text('REAR WING'), findsOneWidget);

    await tester.tap(find.text('Racing'));
    await tester.pumpAndSettle();
    expect(find.text('Italian Grand Prix'), findsOneWidget);
    final map = find.byKey(const ValueKey('racing-circuit-map'));
    final monza = tester.widget<CustomPaint>(map).painter!;
    await tester.tap(find.text('Suzuka'));
    await tester.pumpAndSettle();
    expect(find.text('Japanese Grand Prix'), findsOneWidget);
    expect(find.text('RACE WEEKEND'), findsOneWidget);
    expect(
      tester.widget<CustomPaint>(map).painter!.shouldRepaint(monza),
      isTrue,
    );

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Dark mode'), findsOneWidget);
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    expect(find.text('Light mode'), findsOneWidget);

    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    expect(
      Theme.of(tester.element(find.text('ITALIAN GRAND PRIX'))).brightness,
      Brightness.light,
    );

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    expect(find.text('Dark mode'), findsOneWidget);
  });
}
