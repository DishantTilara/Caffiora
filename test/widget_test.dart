import 'package:flutter_test/flutter_test.dart';
import 'package:caffiora/main.dart';

void main() {
  testWidgets('The app opens on the splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('CAFFIORA'), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text('Skip'), findsOneWidget);
  });
}
