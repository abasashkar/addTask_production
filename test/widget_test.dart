import 'package:flutter_test/flutter_test.dart';

import 'package:addstack/main.dart';

void main() {
  testWidgets('Dashboard renders and shows the page title', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const AdstacksApp());

    // Initial frame shows a loading indicator while mock data is fetched.
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsWidgets);
    expect(find.text('Top Rating\nProject'), findsOneWidget);
  });
}
