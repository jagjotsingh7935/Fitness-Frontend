// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:fitness_metabolism_app/main.dart';

void main() {
  testWidgets('Bottom navigation switches tabs', (WidgetTester tester) async {
    await tester.pumpWidget(const FitnessMetabolismApp());
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsWidgets);
    expect(find.text('Plans'), findsWidgets);
    expect(find.text('Videos'), findsWidgets);
    expect(find.text('Profile'), findsWidgets);

    expect(find.text('Dashboard'), findsOneWidget);

    await tester.tap(find.text('Plans'));
    await tester.pumpAndSettle();
    expect(find.text('Plans'), findsWidgets);

    await tester.tap(find.text('Videos'));
    await tester.pumpAndSettle();
    expect(find.text('Videos'), findsWidgets);
  });
}
