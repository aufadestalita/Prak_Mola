import 'package:flutter_test/flutter_test.dart';
import 'package:prakmola_aufa/main.dart';

void main() {
  testWidgets('AssetsMediaPage smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Audio Motivasi'), findsOneWidget);
  });
}
