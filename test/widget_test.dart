import 'package:flutter_test/flutter_test.dart';
import 'package:shareplate/main.dart';

void main() {
  testWidgets('Welcome screen displays SharePlate', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SharePlateApp());

    expect(find.text('SharePlate'), findsOneWidget);
    expect(find.text('Good food. Shared with care.'), findsOneWidget);
  });

  testWidgets('Welcome screen displays Get Started button', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SharePlateApp());

    expect(find.text('Get Started'), findsOneWidget);
  });

  testWidgets('Get Started opens role selection screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SharePlateApp());

    await tester.ensureVisible(find.text('Get Started'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('Choose Your Role'), findsOneWidget);
    expect(find.text('I want to donate food'), findsOneWidget);
    expect(find.text('I need food'), findsOneWidget);
  });
}
