import 'package:flutter_test/flutter_test.dart';
import 'package:god_life/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const GodLifeApp());
    expect(find.byType(GodLifeApp), findsOneWidget);
  });
}
