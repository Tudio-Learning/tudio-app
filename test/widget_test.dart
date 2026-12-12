import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tudio_app/app/app.dart';

void main() {
  testWidgets('TudioApp boots and renders initial Splash Screen placeholder', (
    tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: TudioApp()));
    await tester.pumpAndSettle();

    expect(find.text('Splash Screen'), findsOneWidget);
  });
}
