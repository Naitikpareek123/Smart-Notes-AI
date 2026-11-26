import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_notes_ai/main.dart';

void main() {
  testWidgets('SmartNotesApp smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: SmartNotesApp(),
      ),
    );
    // Let the splash screen animations and timer settle
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 2000));
    await tester.pumpAndSettle();

    // Verify app rendered
    expect(find.byType(SmartNotesApp), findsOneWidget);
  });
}
