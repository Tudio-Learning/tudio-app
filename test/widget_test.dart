import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tudio_app/app/app.dart';
import 'package:tudio_app/features/authentication/presentation/screens/splash_screen.dart';

void main() {
  testWidgets('TudioApp boots and renders initial SplashScreen', (
    tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: TudioApp()));
    await tester.pumpAndSettle();

    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.bySemanticsLabel('Tudio'), findsOneWidget);
  });
}
