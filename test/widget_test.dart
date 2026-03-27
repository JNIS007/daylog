import 'package:flutter_test/flutter_test.dart';
import 'package:daylog/app.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpAndSettle();
    await tester.pumpWidget(const App());
    await tester.pumpAndSettle();

    expect(find.text('Welcome to Daylog'), findsOneWidget);
  });
}
