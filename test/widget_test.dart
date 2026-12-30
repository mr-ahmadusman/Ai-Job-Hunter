import 'package:aijobhunter/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Job Hunter splash renders brand name and version', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: JobHunterApp()));
    await tester.pump();

    expect(find.text('Job Hunter'), findsWidgets);
    expect(find.text('VERSION 2.1.0'), findsOneWidget);
  });
}
